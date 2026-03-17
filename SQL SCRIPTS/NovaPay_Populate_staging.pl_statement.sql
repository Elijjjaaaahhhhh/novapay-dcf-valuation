USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Populate staging.pl_statement
-- Phase 6 - Step 4
-- Figures read directly from Excel model
-- ============================================

INSERT INTO staging.pl_statement (
    fiscal_year, total_revenue, personnel_expenses,
    impairment_charge, technology_costs, marketing_costs,
    general_admin, total_opex, ebitda, ebitda_margin,
    depreciation, ebit, interest_expense, ebt,
    tax, net_income, net_income_margin
)
VALUES
    ('FY2024', 6.99,  2.66, 1.38, 0.84, 0.56, 0.49, 5.92,  1.07, 0.1530, 0.17, 0.90, 0.91, -0.01, 0.00, -0.01, -0.0020),
    ('FY2025', 9.74,  3.55, 2.00, 1.10, 0.71, 0.68, 8.04,  1.70, 0.1749, 0.24, 1.46, 1.14,  0.32, 0.09,  0.22,  0.0227),
    ('FY2026', 12.75, 4.46, 2.70, 1.34, 0.83, 0.89, 10.22, 2.53, 0.1984, 0.32, 2.21, 1.34,  0.87, 0.26,  0.61,  0.0479),
    ('FY2027', 15.87, 5.32, 3.45, 1.55, 0.91, 1.11, 12.34, 3.53, 0.2225, 0.40, 3.13, 1.47,  1.67, 0.50,  1.17,  0.0735),
    ('FY2028', 18.81, 6.02, 4.21, 1.69, 0.94, 1.32, 14.18, 4.63, 0.2462, 0.47, 4.16, 1.51,  2.66, 0.80,  1.86,  0.0988),
    ('FY2029', 21.63, 6.92, 4.97, 1.95, 1.08, 1.51, 16.43, 5.20, 0.2402, 0.54, 4.65, 1.73,  2.92, 0.88,  2.05,  0.0947);
GO

-- Verify
SELECT fiscal_year, total_revenue, ebitda, ebitda_margin, net_income
FROM staging.pl_statement
ORDER BY fiscal_year;
GO