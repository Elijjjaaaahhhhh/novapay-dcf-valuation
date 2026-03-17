USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Populate dim_years
-- Phase 6 - Step 2
-- ============================================

INSERT INTO staging.dim_years 
    (fiscal_year, year_number, is_base_year, is_forecast)
VALUES
    ('FY2024', 2024, 1, 0),
    ('FY2025', 2025, 0, 1),
    ('FY2026', 2026, 0, 1),
    ('FY2027', 2027, 0, 1),
    ('FY2028', 2028, 0, 1),
    ('FY2029', 2029, 0, 1);
GO

-- Verify
SELECT * FROM staging.dim_years;
GO