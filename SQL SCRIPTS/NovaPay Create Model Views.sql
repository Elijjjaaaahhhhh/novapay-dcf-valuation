USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Create Model Views
-- Phase 6 - Step 10
-- Power BI connects to these views
-- ============================================

-- VIEW 1: Revenue Summary for Power BI
CREATE OR ALTER VIEW model.vw_revenue_summary AS
SELECT
    r.fiscal_year,
    d.year_number,
    d.is_base_year,
    d.is_forecast,
    r.gross_loan_book,
    r.nim_rate * 100                    AS nim_pct,
    r.net_interest_income,
    r.npl_ratio * 100                   AS npl_pct,
    r.loan_loss_provision,
    r.gross_lending_revenue,
    r.payment_volume,
    r.take_rate * 100                   AS take_rate_pct,
    r.payments_revenue,
    r.active_agents,
    r.monthly_rev_per_agent,
    r.agency_revenue,
    r.total_revenue,
    r.lending_pct_revenue * 100         AS lending_mix_pct,
    r.payments_pct_revenue * 100        AS payments_mix_pct,
    r.agency_pct_revenue * 100          AS agency_mix_pct
FROM staging.revenue_build r
JOIN staging.dim_years d ON r.fiscal_year = d.fiscal_year;
GO

-- VIEW 2: P&L Summary for Power BI
CREATE OR ALTER VIEW model.vw_pl_summary AS
SELECT
    p.fiscal_year,
    d.year_number,
    d.is_forecast,
    p.total_revenue,
    p.personnel_expenses,
    p.impairment_charge,
    p.technology_costs,
    p.marketing_costs,
    p.general_admin,
    p.total_opex,
    p.ebitda,
    p.ebitda_margin * 100               AS ebitda_margin_pct,
    p.depreciation,
    p.ebit,
    p.interest_expense,
    p.ebt,
    p.tax,
    p.net_income,
    p.net_income_margin * 100           AS net_income_margin_pct,
    -- Derived metrics for Power BI cards
    p.total_opex / p.total_revenue * 100 AS opex_ratio_pct,
    p.impairment_charge / p.total_revenue * 100 AS impairment_ratio_pct
FROM staging.pl_statement p
JOIN staging.dim_years d ON p.fiscal_year = d.fiscal_year;
GO

-- VIEW 3: Balance Sheet Summary for Power BI
CREATE OR ALTER VIEW model.vw_balance_sheet AS
SELECT
    b.fiscal_year,
    d.year_number,
    d.is_forecast,
    b.cash_equivalents,
    b.gross_loan_book,
    b.loan_loss_reserve,
    b.net_loan_book,
    b.other_current_assets,
    b.total_current_assets,
    b.ppe_net,
    b.intangible_assets,
    b.total_noncurrent_assets,
    b.total_assets,
    b.accounts_payable,
    b.customer_deposits,
    b.total_current_liab,
    b.total_borrowings,
    b.wholesale_credit_lines,
    b.total_noncurrent_liab,
    b.total_liabilities,
    b.share_capital,
    b.retained_earnings,
    b.total_equity,
    b.total_liab_equity,
    b.balance_check,
    -- Derived ratios
    b.total_borrowings / b.total_assets * 100   AS leverage_ratio_pct,
    b.cash_equivalents / b.total_assets * 100   AS cash_ratio_pct,
    b.net_loan_book / b.total_assets * 100      AS loan_book_concentration_pct
FROM staging.balance_sheet b
JOIN staging.dim_years d ON b.fiscal_year = d.fiscal_year;
GO

-- VIEW 4: DCF Valuation for Power BI
CREATE OR ALTER VIEW model.vw_dcf_valuation AS
SELECT
    v.fiscal_year,
    d.year_number,
    v.fcff,
    v.discount_factor,
    v.pv_fcff
FROM staging.dcf_valuation v
JOIN staging.dim_years d ON v.fiscal_year = d.fiscal_year;
GO

-- VIEW 5: Scenario Comparison for Power BI
CREATE OR ALTER VIEW model.vw_scenarios AS
SELECT
    scenario_name,
    npl_ratio * 100                     AS npl_pct,
    revenue_growth_adj * 100            AS revenue_growth_adj_pct,
    wacc * 100                          AS wacc_pct,
    terminal_growth_rate * 100          AS tgr_pct,
    equity_value_ngn,
    equity_value_usd,
    enterprise_value,
    revenue_cagr * 100                  AS revenue_cagr_pct,
    ebitda_margin_fy2029 * 100          AS ebitda_margin_pct,
    net_debt,
    ev_revenue_multiple,
    -- Scenario ranking for Power BI sorting
    CASE scenario_name
        WHEN 'BEAR' THEN 1
        WHEN 'BASE' THEN 2
        WHEN 'BULL' THEN 3
    END AS scenario_order
FROM staging.scenarios;
GO

-- VIEW 6: WACC Waterfall for Power BI
CREATE OR ALTER VIEW model.vw_wacc_components AS
SELECT
    component,
    value * 100     AS value_pct,
    description,
    source,
    -- Order for waterfall chart
    CASE component
        WHEN 'Risk Free Rate'           THEN 1
        WHEN 'Beta'                     THEN 2
        WHEN 'Equity Risk Premium'      THEN 3
        WHEN 'Country Risk Premium'     THEN 4
        WHEN 'Cost of Equity'           THEN 5
        WHEN 'Pre-tax Cost of Debt'     THEN 6
        WHEN 'After-tax Cost of Debt'   THEN 7
        WHEN 'Equity Weight'            THEN 8
        WHEN 'Debt Weight'              THEN 9
        WHEN 'WACC'                     THEN 10
    END AS display_order
FROM staging.wacc_summary;
GO

-- VIEW 7: Executive Summary for Power BI KPI cards
CREATE OR ALTER VIEW reporting.vw_executive_summary AS
SELECT
    s.equity_value_ngn          AS base_equity_value_ngn,
    s.equity_value_usd          AS base_equity_value_usd,
    s.enterprise_value          AS base_ev,
    s.net_debt                  AS net_debt,
    s.wacc_used * 100           AS wacc_pct,
    s.terminal_growth_rate * 100 AS tgr_pct,
    s.tv_pct_ev * 100           AS tv_pct_ev,
    -- Bear and Bull from scenarios
    bear.equity_value_ngn       AS bear_equity_ngn,
    bull.equity_value_ngn       AS bull_equity_ngn,
    -- Valuation range
    bull.equity_value_ngn - bear.equity_value_ngn AS valuation_range_ngn
FROM staging.dcf_summary s
CROSS JOIN (SELECT equity_value_ngn FROM staging.scenarios WHERE scenario_name = 'BEAR') bear
CROSS JOIN (SELECT equity_value_ngn FROM staging.scenarios WHERE scenario_name = 'BULL') bull;
GO

-- Confirm all views created
SELECT
    v.name          AS ViewName,
    s.name          AS SchemaName
FROM sys.views v
JOIN sys.schemas s ON v.schema_id = s.schema_id
WHERE s.name IN ('model', 'reporting')
ORDER BY s.name, v.name;
GO