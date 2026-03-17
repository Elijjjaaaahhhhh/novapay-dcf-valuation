USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Populate staging.revenue_build
-- Phase 6 - Step 3
-- All figures in ₦ billions unless noted
-- ============================================

INSERT INTO staging.revenue_build (
    fiscal_year, gross_loan_book, nim_rate,
    net_interest_income, npl_ratio, loan_loss_provision,
    gross_lending_revenue, payment_volume, take_rate,
    payments_revenue, active_agents, monthly_rev_per_agent,
    agency_revenue, total_revenue, lending_pct_revenue,
    payments_pct_revenue, agency_pct_revenue
)
VALUES
    ('FY2024', 42.00, 0.0820, 3.44, 0.0410, 1.38, 3.44, 380.00, 0.0045, 1.71, 8200,  18700, 1.84, 6.99,  0.492, 0.244, 0.263),
    ('FY2025', 60.90, 0.0800, 4.87, 0.0410, 2.00, 4.87, 589.00, 0.0042, 2.47, 10660, 18700, 2.39, 9.74,  0.500, 0.254, 0.246),
    ('FY2026', 82.22, 0.0800, 6.58, 0.0410, 2.70, 6.58, 836.38, 0.0038, 3.18, 13325, 18700, 2.99, 12.75, 0.516, 0.249, 0.235),
    ('FY2027', 105.24, 0.0800, 8.42, 0.0410, 3.45, 8.42, 1104.02, 0.0035, 3.86, 15990, 18700, 3.59, 15.87, 0.530, 0.243, 0.226),
    ('FY2028', 128.39, 0.0800, 10.27, 0.0410, 4.21, 10.27, 1380.03, 0.0032, 4.42, 18389, 18700, 4.13, 18.81, 0.546, 0.235, 0.219),
    ('FY2029', 151.50, 0.0800, 12.12, 0.0410, 4.97, 12.12, 1656.03, 0.0030, 4.97, 20227, 18700, 4.54, 21.63, 0.560, 0.230, 0.210);
GO

-- Verify
SELECT 
    fiscal_year,
    gross_loan_book,
    total_revenue,
    lending_pct_revenue,
    payments_pct_revenue,
    agency_pct_revenue
FROM staging.revenue_build
ORDER BY fiscal_year;
GO