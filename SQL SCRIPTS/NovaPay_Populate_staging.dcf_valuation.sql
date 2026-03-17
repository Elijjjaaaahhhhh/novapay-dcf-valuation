USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Populate staging.dcf_valuation
-- Phase 6 - Step 6
-- FY2024 is base year — FCFF not discounted
-- ============================================

INSERT INTO staging.dcf_valuation (
    fiscal_year, fcff, discount_factor, pv_fcff
)
VALUES
    ('FY2024', 0.24,  1.0000, 0.00),
    ('FY2025', 1.27,  0.7914, 1.01),
    ('FY2026', 2.00,  0.6263, 1.25),
    ('FY2027', 2.90,  0.4957, 1.44),
    ('FY2028', 3.92,  0.3923, 1.54),
    ('FY2029', 4.41,  0.3105, 1.37);
GO

-- Verify
SELECT fiscal_year, fcff, discount_factor, pv_fcff
FROM staging.dcf_valuation
ORDER BY fiscal_year;
GO