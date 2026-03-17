USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Final Data Integrity Check
-- Phase 6 - Step 11
-- ============================================

-- Check 1: Row counts across all staging tables
SELECT 'dim_years'        AS TableName, COUNT(*) AS row_count FROM staging.dim_years
UNION ALL
SELECT 'revenue_build',                 COUNT(*) FROM staging.revenue_build
UNION ALL
SELECT 'pl_statement',                  COUNT(*) FROM staging.pl_statement
UNION ALL
SELECT 'balance_sheet',                 COUNT(*) FROM staging.balance_sheet
UNION ALL
SELECT 'dcf_valuation',                 COUNT(*) FROM staging.dcf_valuation
UNION ALL
SELECT 'dcf_summary',                   COUNT(*) FROM staging.dcf_summary
UNION ALL
SELECT 'scenarios',                     COUNT(*) FROM staging.scenarios
UNION ALL
SELECT 'wacc_summary',                  COUNT(*) FROM staging.wacc_summary;
GO

-- Check 2: Executive summary view — the key output
SELECT * FROM reporting.vw_executive_summary;
GO

-- Check 3: Revenue mix verification
SELECT
    fiscal_year,
    total_revenue,
    ROUND(lending_mix_pct, 1)   AS lending_pct,
    ROUND(payments_mix_pct, 1)  AS payments_pct,
    ROUND(agency_mix_pct, 1)    AS agency_pct
FROM model.vw_revenue_summary
ORDER BY fiscal_year;
GO

-- Check 4: Scenario ranking
SELECT
    scenario_name,
    scenario_order,
    equity_value_ngn,
    ROUND(wacc_pct, 1)          AS wacc_pct,
    ROUND(npl_pct, 1)           AS npl_pct
FROM model.vw_scenarios
ORDER BY scenario_order;
GO