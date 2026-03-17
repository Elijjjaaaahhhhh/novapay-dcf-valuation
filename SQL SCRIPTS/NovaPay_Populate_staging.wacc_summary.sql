USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Populate staging.wacc_summary
-- Phase 6 - Step 9
-- ============================================

INSERT INTO staging.wacc_summary (
    component, value, description, source
)
VALUES
    ('Risk Free Rate',        0.1650, 'Nigerian sovereign rate',           'CBN 364-day T-bill rate 2024'),
    ('Beta',                  1.3500, 'Systematic risk vs Nigerian market', 'Estimated unlevered fintech beta'),
    ('Equity Risk Premium',   0.0600, 'Emerging market ERP',               'Damodaran EM Premium 2024'),
    ('Country Risk Premium',  0.0450, 'Nigeria specific risk',             'Nigeria sovereign CDS spread implied'),
    ('Cost of Equity',        0.2910, 'Ke = Rf + B*ERP + CRP',            'CAPM calculation'),
    ('Pre-tax Cost of Debt',  0.2850, 'CBN MPR + credit spread',          'CBN MPR 27.25% + 1.25% spread'),
    ('After-tax Cost of Debt',0.2000, 'Kd x (1 - tax rate)',              'Tax shield at 30% CIT'),
    ('Equity Weight',         0.7000, 'Series B capital structure',        'Equity-heavy pre-profit stage'),
    ('Debt Weight',           0.3000, 'Series B capital structure',        'Minority debt financing'),
    ('WACC',                  0.2635, 'Weighted average cost of capital',  'Calculated from components');
GO

-- Verify
SELECT component, value, source
FROM staging.wacc_summary
ORDER BY wacc_id;
GO