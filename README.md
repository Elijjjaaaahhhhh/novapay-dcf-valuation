# NovaPay Financial Services Limited — DCF Valuation Model

![Status](https://img.shields.io/badge/Status-Complete-brightgreen)
![Tools](https://img.shields.io/badge/Tools-Excel%20%7C%20SQL%20Server%20%7C%20Power%20BI-blue)
![Type](https://img.shields.io/badge/Type-Portfolio%20Project-navy)

## Overview

Investment-grade DCF valuation model for **NovaPay Financial Services Limited** — a fictional Nigerian fintech calibrated to real market benchmarks. Built as a portfolio project targeting **Investment Banking (M&A/Coverage)** and **Big 4 Transaction Advisory Services (TAS)** roles.

This project demonstrates end-to-end financial modelling and data engineering capability across four tools:
```
Excel → SQL Server 2022 → Power BI Desktop → PowerPoint
```

---

## Project Structure
```
NOVAPAY FINANCIAL MODEL/
├── Model/
│   └── NovaPay_DCF_Model_v1.2.xlsx     # Full integrated financial model
├── Presentation_Memo/
│   └── NovaPay_Investment_Memo.pptx    # 8-slide investment memo
├── Report/
│   └── NovaPay Valuation Report IB Grade.pbix  # Power BI dashboard
│   └── NovaPay Valuation Report IB Grade.pdf   # Exported dashboard
└── SQL Scripts/
    ├── NovaPay Table Creation.sql
    ├── NovaPay Create Model Views.sql
    ├── NovaPay Final Data Integrity Check.sql
    └── Populate scripts (8 files)
```

---

## What Was Built

### 1. Excel Financial Model
A fully integrated 3-statement financial model with DCF valuation built from scratch.

**Tabs:**
| Tab | Contents |
|-----|----------|
| READ ME | Model guide, assumption log, modelling notes |
| INPUTS | Single source of truth — all hardcoded assumptions |
| REVENUE BUILD | 3-stream bottoms-up revenue model |
| P&L | Income statement FY2024–FY2029 |
| BALANCE SHEET | Assets, liabilities, equity — balances to zero every year |
| CASH FLOW | OCF, ICF, FCF — FCFF calculated |
| DCF | WACC, terminal value, enterprise value, equity bridge |
| SENSITIVITY | 2-variable data tables + bull/base/bear scenarios |
| CHECKS | Model integrity dashboard — all checks green |

**Key model features:**
- Fully integrated 3-statement model — net income flows to retained earnings and CFS, closing cash ties to balance sheet
- IFRS 9-compliant loan loss provisioning as P&L impairment charge
- Linear interpolation of operating costs from FY2024 to FY2029
- Gordon Growth Model terminal value with g < WACC validation
- Balancing plug (wholesale credit lines) with full economic justification
- Sensitivity tables: WACC vs TGR, Revenue Growth vs NPL ratio

---

### 2. SQL Server 2022 Data Layer

Three-schema database architecture built in SQL Server 2022 Express.
```
NovaPay_DCF (database)
├── staging    → Raw model outputs from Excel (8 tables)
├── model      → Clean views for Power BI (6 views)
└── reporting  → Executive summary layer (1 view)
```

**Tables:** `dim_years`, `revenue_build`, `pl_statement`, `balance_sheet`, `dcf_valuation`, `dcf_summary`, `scenarios`, `wacc_summary`

**Views:** `vw_revenue_summary`, `vw_pl_summary`, `vw_balance_sheet`, `vw_dcf_valuation`, `vw_scenarios`, `vw_wacc_components`, `vw_executive_summary`

---

### 3. Power BI Dashboard

4-page interactive dashboard connected to SQL Server via model/reporting views.

| Page | Contents |
|------|----------|
| Executive Summary | 4 KPI cards, scenario comparison, equity bridge, key assumptions |
| Financial Performance | Revenue growth, EBITDA margin, revenue mix, cost breakdown |
| DCF & Valuation | FCFF growth, WACC build-up, discount factors |
| Balance Sheet & Risk | Asset composition, funding structure, loan book vs provisions |

**12 DAX measures** including FCFF sum, scenario equity values, Revenue CAGR, and EBITDA margin.

---

### 4. Investment Memo (PowerPoint)

8-slide investment-grade presentation including:
- Cover page with key metrics
- Executive summary with Bull/Base/Bear scenarios
- Company overview — 3-stream business model
- Financial summary table FY2024–FY2029
- DCF valuation — WACC build-up and equity bridge
- Sensitivity analysis — both 2-variable tables
- Power BI dashboard showcase
- Investment conclusion — thesis for each scenario

---

## Valuation Summary

| Scenario | Equity Value (₦B) | Equity Value (USD) | WACC | NPL |
|----------|-------------------|-------------------|------|-----|
| **Bear** | -₦4.78B | -$3.08M | 28.4% | 7.5% |
| **Base** | **₦8.24B** | **$5.32M** | **26.4%** | **4.1%** |
| **Bull** | ₦29.95B | $19.32M | 24.4% | 2.5% |

**Key finding:** NPL ratio is the primary value driver. Equity value turns negative at NPL above 7.5% regardless of revenue growth.

---

## Key Assumptions

| Assumption | Value | Source |
|------------|-------|--------|
| Risk Free Rate | 16.5% | CBN 364-day T-bill 2024 |
| Equity Risk Premium | 6.0% | Damodaran EM Premium 2024 |
| Country Risk Premium | 4.5% | Nigeria sovereign CDS spread |
| Beta | 1.35x | Unlevered fintech estimate |
| Cost of Equity | 29.1% | CAPM |
| WACC | 26.4% | Weighted average |
| Terminal Growth Rate | 4.5% | Nigeria long-run nominal GDP |
| Company Income Tax | 30.0% | CITA 2004 |
| NPL Coverage Ratio | 80.0% | IFRS 9 Stage 1/2/3 |

---

## Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| Microsoft Excel | 365 | 3-statement model, DCF, sensitivity |
| SQL Server | 2022 Express | Data layer — staging, model, reporting |
| SQL Server Management Studio | 19 | Database management and scripting |
| Power BI Desktop | Latest | Interactive 4-page dashboard |
| PowerPoint | 365 | 8-slide investment memo |

---

## How to Use

### Excel Model
1. Open `Model/NovaPay_DCF_Model_v1.2.xlsx`
2. All assumptions live in the **INPUTS tab** (gold tab) in blue font
3. Change any blue cell — the entire model updates automatically
4. Check the **CHECKS tab** — all rows must show green before relying on outputs

### SQL Server
1. Open SSMS and connect to your local SQL Server instance
2. Run scripts in this order:
   - `NovaPay Table Creation.sql`
   - All `NovaPay_Populate_*.sql` scripts
   - `NovaPay Create Model Views.sql`
   - `NovaPay Final Data Integrity Check.sql` to verify

### Power BI
1. Open `Report/NovaPay Valuation Report IB Grade.pbix`
2. Update the SQL Server connection to your local instance
3. Refresh data

---

## Comparable Companies

Moniepoint · Paystack · PalmPay · Kuda · FairMoney · Carbon

---

## Author

**Ibeh Chidera Elijah**
Portfolio Project #3 — Investment Banking / Big 4 TAS
March 2026

---

*This model uses a fictional company calibrated to real Nigerian market benchmarks. All financial data is illustrative. Not investment advice.*
```

