USE NovaPay_DCF;
GO

-- ============================================
-- NOVAPAY DCF — Populate staging.dcf_summary
-- Phase 6 - Step 7
-- Single row — the valuation output
-- ============================================

INSERT INTO staging.dcf_summary (
    sum_pv_fcff, terminal_value, pv_terminal_value,
    enterprise_value, total_debt, cash, net_debt,
    equity_value_ngn, equity_value_usd, wacc_used,
    terminal_growth_rate, tv_pct_ev
)
VALUES
    (6.60, 21.07, 6.54, 13.14, 8.40, 3.50, 4.90, 8.24, 5.32, 0.2635, 0.0450, 0.4977);
GO

-- Verify
SELECT * FROM staging.dcf_summary;
GO