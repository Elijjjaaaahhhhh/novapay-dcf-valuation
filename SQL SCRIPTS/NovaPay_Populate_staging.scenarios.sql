USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Populate staging.scenarios
-- Phase 6 - Step 8
-- ============================================

INSERT INTO staging.scenarios (
    scenario_name, npl_ratio, revenue_growth_adj,
    wacc, terminal_growth_rate, equity_value_ngn,
    equity_value_usd, enterprise_value, revenue_cagr,
    ebitda_margin_fy2029, net_debt, ev_revenue_multiple
)
VALUES
    ('BEAR', 0.0750, -0.1500, 0.2840, 0.0350, -4.78,  -3.08,  0.12,  0.1064, 0.0480, 4.90, 0.0172),
    ('BASE', 0.0410,  0.0000, 0.2635, 0.0450,  8.24,   5.32,  13.14, 0.2535, 0.2400, 4.90, 1.8798),
    ('BULL', 0.0250,  0.1500, 0.2440, 0.0550, 29.95,  19.32,  34.85, 0.4005, 0.3310, 4.90, 4.9857);
GO

-- Verify
SELECT scenario_name, equity_value_ngn, enterprise_value, ebitda_margin_fy2029
FROM staging.scenarios
ORDER BY equity_value_ngn;
GO