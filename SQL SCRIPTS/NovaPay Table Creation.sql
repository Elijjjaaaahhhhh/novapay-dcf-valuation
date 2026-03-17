USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Staging Tables
-- Phase 6 - Step 1
-- Drop and recreate for clean build
-- ============================================

-- TABLE 1: Year dimension (master list of forecast years)
IF OBJECT_ID('staging.dim_years', 'U') IS NOT NULL
    DROP TABLE staging.dim_years;

CREATE TABLE staging.dim_years (
    year_id         INT IDENTITY(1,1) PRIMARY KEY,
    fiscal_year     VARCHAR(10) NOT NULL,
    year_number     INT NOT NULL,
    is_base_year    BIT NOT NULL DEFAULT 0,
    is_forecast     BIT NOT NULL DEFAULT 0,
    created_date    DATETIME DEFAULT GETDATE()
);
GO

-- TABLE 2: Revenue build outputs
IF OBJECT_ID('staging.revenue_build', 'U') IS NOT NULL
    DROP TABLE staging.revenue_build;

CREATE TABLE staging.revenue_build (
    revenue_id              INT IDENTITY(1,1) PRIMARY KEY,
    fiscal_year             VARCHAR(10) NOT NULL,
    gross_loan_book         DECIMAL(18,2) NOT NULL,
    nim_rate                DECIMAL(8,4) NOT NULL,
    net_interest_income     DECIMAL(18,2) NOT NULL,
    npl_ratio               DECIMAL(8,4) NOT NULL,
    loan_loss_provision     DECIMAL(18,2) NOT NULL,
    gross_lending_revenue   DECIMAL(18,2) NOT NULL,
    payment_volume          DECIMAL(18,2) NOT NULL,
    take_rate               DECIMAL(8,4) NOT NULL,
    payments_revenue        DECIMAL(18,2) NOT NULL,
    active_agents           INT NOT NULL,
    monthly_rev_per_agent   DECIMAL(18,2) NOT NULL,
    agency_revenue          DECIMAL(18,2) NOT NULL,
    total_revenue           DECIMAL(18,2) NOT NULL,
    lending_pct_revenue     DECIMAL(8,4) NOT NULL,
    payments_pct_revenue    DECIMAL(8,4) NOT NULL,
    agency_pct_revenue      DECIMAL(8,4) NOT NULL,
    created_date            DATETIME DEFAULT GETDATE()
);
GO

-- TABLE 3: P&L outputs
IF OBJECT_ID('staging.pl_statement', 'U') IS NOT NULL
    DROP TABLE staging.pl_statement;

CREATE TABLE staging.pl_statement (
    pl_id                   INT IDENTITY(1,1) PRIMARY KEY,
    fiscal_year             VARCHAR(10) NOT NULL,
    total_revenue           DECIMAL(18,2) NOT NULL,
    personnel_expenses      DECIMAL(18,2) NOT NULL,
    impairment_charge       DECIMAL(18,2) NOT NULL,
    technology_costs        DECIMAL(18,2) NOT NULL,
    marketing_costs         DECIMAL(18,2) NOT NULL,
    general_admin           DECIMAL(18,2) NOT NULL,
    total_opex              DECIMAL(18,2) NOT NULL,
    ebitda                  DECIMAL(18,2) NOT NULL,
    ebitda_margin           DECIMAL(8,4) NOT NULL,
    depreciation            DECIMAL(18,2) NOT NULL,
    ebit                    DECIMAL(18,2) NOT NULL,
    interest_expense        DECIMAL(18,2) NOT NULL,
    ebt                     DECIMAL(18,2) NOT NULL,
    tax                     DECIMAL(18,2) NOT NULL,
    net_income              DECIMAL(18,2) NOT NULL,
    net_income_margin       DECIMAL(8,4) NOT NULL,
    created_date            DATETIME DEFAULT GETDATE()
);
GO

-- TABLE 4: Balance Sheet outputs
IF OBJECT_ID('staging.balance_sheet', 'U') IS NOT NULL
    DROP TABLE staging.balance_sheet;

CREATE TABLE staging.balance_sheet (
    bs_id                   INT IDENTITY(1,1) PRIMARY KEY,
    fiscal_year             VARCHAR(10) NOT NULL,
    cash_equivalents        DECIMAL(18,2) NOT NULL,
    gross_loan_book         DECIMAL(18,2) NOT NULL,
    loan_loss_reserve       DECIMAL(18,2) NOT NULL,
    net_loan_book           DECIMAL(18,2) NOT NULL,
    other_current_assets    DECIMAL(18,2) NOT NULL,
    total_current_assets    DECIMAL(18,2) NOT NULL,
    ppe_net                 DECIMAL(18,2) NOT NULL,
    intangible_assets       DECIMAL(18,2) NOT NULL,
    total_noncurrent_assets DECIMAL(18,2) NOT NULL,
    total_assets            DECIMAL(18,2) NOT NULL,
    accounts_payable        DECIMAL(18,2) NOT NULL,
    customer_deposits       DECIMAL(18,2) NOT NULL,
    total_current_liab      DECIMAL(18,2) NOT NULL,
    total_borrowings        DECIMAL(18,2) NOT NULL,
    wholesale_credit_lines  DECIMAL(18,2) NOT NULL,
    total_noncurrent_liab   DECIMAL(18,2) NOT NULL,
    total_liabilities       DECIMAL(18,2) NOT NULL,
    share_capital           DECIMAL(18,2) NOT NULL,
    retained_earnings       DECIMAL(18,2) NOT NULL,
    total_equity            DECIMAL(18,2) NOT NULL,
    total_liab_equity       DECIMAL(18,2) NOT NULL,
    balance_check           VARCHAR(20) NOT NULL,
    created_date            DATETIME DEFAULT GETDATE()
);
GO

-- TABLE 5: DCF outputs
IF OBJECT_ID('staging.dcf_valuation', 'U') IS NOT NULL
    DROP TABLE staging.dcf_valuation;

CREATE TABLE staging.dcf_valuation (
    dcf_id                  INT IDENTITY(1,1) PRIMARY KEY,
    fiscal_year             VARCHAR(10) NOT NULL,
    fcff                    DECIMAL(18,2) NOT NULL,
    discount_factor         DECIMAL(8,6) NOT NULL,
    pv_fcff                 DECIMAL(18,2) NOT NULL,
    created_date            DATETIME DEFAULT GETDATE()
);
GO

-- TABLE 6: DCF summary (one row — the valuation output)
IF OBJECT_ID('staging.dcf_summary', 'U') IS NOT NULL
    DROP TABLE staging.dcf_summary;

CREATE TABLE staging.dcf_summary (
    summary_id              INT IDENTITY(1,1) PRIMARY KEY,
    sum_pv_fcff             DECIMAL(18,2) NOT NULL,
    terminal_value          DECIMAL(18,2) NOT NULL,
    pv_terminal_value       DECIMAL(18,2) NOT NULL,
    enterprise_value        DECIMAL(18,2) NOT NULL,
    total_debt              DECIMAL(18,2) NOT NULL,
    cash                    DECIMAL(18,2) NOT NULL,
    net_debt                DECIMAL(18,2) NOT NULL,
    equity_value_ngn        DECIMAL(18,2) NOT NULL,
    equity_value_usd        DECIMAL(18,2) NOT NULL,
    wacc_used               DECIMAL(8,4) NOT NULL,
    terminal_growth_rate    DECIMAL(8,4) NOT NULL,
    tv_pct_ev               DECIMAL(8,4) NOT NULL,
    created_date            DATETIME DEFAULT GETDATE()
);
GO

-- TABLE 7: Scenario comparison
IF OBJECT_ID('staging.scenarios', 'U') IS NOT NULL
    DROP TABLE staging.scenarios;

CREATE TABLE staging.scenarios (
    scenario_id             INT IDENTITY(1,1) PRIMARY KEY,
    scenario_name           VARCHAR(20) NOT NULL,
    npl_ratio               DECIMAL(8,4) NOT NULL,
    revenue_growth_adj      DECIMAL(8,4) NOT NULL,
    wacc                    DECIMAL(8,4) NOT NULL,
    terminal_growth_rate    DECIMAL(8,4) NOT NULL,
    equity_value_ngn        DECIMAL(18,2) NOT NULL,
    equity_value_usd        DECIMAL(18,2) NOT NULL,
    enterprise_value        DECIMAL(18,2) NOT NULL,
    revenue_cagr            DECIMAL(8,4) NOT NULL,
    ebitda_margin_fy2029    DECIMAL(8,4) NOT NULL,
    net_debt                DECIMAL(18,2) NOT NULL,
    ev_revenue_multiple     DECIMAL(8,4) NOT NULL,
    created_date            DATETIME DEFAULT GETDATE()
);
GO

-- TABLE 8: WACC components
IF OBJECT_ID('staging.wacc_summary', 'U') IS NOT NULL
    DROP TABLE staging.wacc_summary;

CREATE TABLE staging.wacc_summary (
    wacc_id                 INT IDENTITY(1,1) PRIMARY KEY,
    component               VARCHAR(50) NOT NULL,
    value                   DECIMAL(8,4) NOT NULL,
    description             VARCHAR(200) NOT NULL,
    source                  VARCHAR(200) NOT NULL,
    created_date            DATETIME DEFAULT GETDATE()
);
GO

-- Confirm all tables created
SELECT 
    t.name          AS TableName,
    s.name          AS SchemaName,
    t.create_date   AS CreatedOn
FROM sys.tables t
JOIN sys.schemas s ON t.schema_id = s.schema_id
WHERE s.name = 'staging'
ORDER BY t.name;
GO