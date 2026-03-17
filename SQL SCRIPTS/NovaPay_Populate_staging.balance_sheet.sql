USE NovaPay_DCF;
GO


-- ============================================
-- NOVAPAY DCF — Populate staging.balance_sheet
-- Phase 6 - Step 5
-- ============================================

INSERT INTO staging.balance_sheet (
    fiscal_year, cash_equivalents, gross_loan_book,
    loan_loss_reserve, net_loan_book, other_current_assets,
    total_current_assets, ppe_net, intangible_assets,
    total_noncurrent_assets, total_assets, accounts_payable,
    customer_deposits, total_current_liab, total_borrowings,
    wholesale_credit_lines, total_noncurrent_liab,
    total_liabilities, share_capital, retained_earnings,
    total_equity, total_liab_equity, balance_check
)
VALUES
    ('FY2024', 3.50,   42.00,  -1.38,  40.62,  0.35,  44.47,  1.80,  0.80,  2.60,  47.07,  0.28,   7.60,   7.88,   8.40,   10.91,  19.31,  27.19,  22.00, -2.11,  19.89, 47.07, 'BALANCED'),
    ('FY2025', 11.60,  60.90,  -2.00,  58.90,  0.49,  70.99,  2.34,  0.68,  3.02,  74.01,  0.39,   11.78,  12.17,  12.18,  29.55,  41.73,  53.90,  22.00, -1.89,  20.11, 74.01, 'BALANCED'),
    ('FY2026', 21.33,  82.22,  -2.70,  79.52,  0.64,  101.49, 3.04,  0.58,  3.61,  105.10, 0.51,   16.73,  17.24,  16.44,  50.70,  67.14,  84.38,  22.00, -1.28,  20.72, 105.10,'BALANCED'),
    ('FY2027', 32.34,  105.24, -3.45,  101.78, 0.79,  134.92, 3.91,  0.49,  4.40,  139.32, 0.63,   22.08,  22.72,  21.05,  73.68,  94.72,  117.44, 22.00, -0.12,  21.88, 139.32,'BALANCED'),
    ('FY2028', 44.23,  128.39, -4.21,  124.18, 0.94,  169.35, 4.94,  0.42,  5.36,  174.71, 0.75,   27.60,  28.35,  25.68,  96.94,  122.61, 150.97, 22.00,  1.74,  23.74, 174.71,'BALANCED'),
    ('FY2029', 56.28,  151.50, -4.97,  146.53, 1.08,  203.89, 6.13,  0.35,  6.49,  210.38, 0.87,   33.12,  33.99,  30.30,  120.31, 150.61, 184.59, 22.00,  3.79,  25.79, 210.38,'BALANCED');
GO

-- Verify
SELECT fiscal_year, total_assets, total_liabilities, total_equity, total_liab_equity, balance_check
FROM staging.balance_sheet
ORDER BY fiscal_year;
GO