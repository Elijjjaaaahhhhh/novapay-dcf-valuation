# NovaPay DCF Valuation: From Excel Model to SQL and Power BI

NovaPay values a fictional Nigerian digital lender with a fully linked three-statement model and discounted cash flow, then moves the model outputs into a layered SQL Server database and a four-page Power BI valuation report. It shows financial modelling and the data work behind it: one source of assumptions, structured tables, checked views and a report built on those views.

**Role focus:** Analytics Engineering, Financial Analytics | **Stack:** Excel, SQL Server 2022 (T-SQL), Power BI (DAX), PowerPoint

![Valuation executive summary](docs/assets/executive-summary.png)

## Key results

| What | Result |
|---|---|
| Base-case valuation | Equity value **NGN 8.24B** (about USD 5.3M), enterprise value NGN 13.14B, WACC 26.4% |
| Scenario range | NGN -4.78B (bear) to NGN 29.95B (bull), a range of NGN 34.7B |
| Main value driver | Non-performing loan ratio: equity value turns negative once NPLs reach 7.5% |
| Data layer | 8 staging tables, 7 views across `staging`, `model` and `reporting` schemas, plus an integrity-check script |
| Delivery | 9-tab Excel model, 4-page Power BI report with 12 DAX measures, 7-slide investment memo |

**Data note:** NovaPay is a fictional company. Its assumptions are calibrated to public Nigerian benchmarks (CBN rates, Damodaran premiums, listed-peer patterns), and all figures are illustrative. This is not investment advice.

## The problem

Digital lenders in Nigeria grow fast but carry credit risk that can erase value quickly. A valuation needs to show not just one number but **how sensitive that number is** to loan quality, growth and the cost of capital, and it needs to be easy to inspect. Spreadsheet-only models are hard to audit and hard to report from, so this project also builds a clean data layer that a BI tool can read directly.

## Architecture

```text
Excel model (INPUTS -> Revenue build -> P&L -> Balance sheet -> Cash flow -> DCF -> Sensitivity -> Checks)
                                   |
                                   v
       SQL Server: staging (8 tables) -> model (6 views) -> reporting (1 view)
                                   |
                                   v
              Power BI report (4 pages, 12 DAX measures) -> PowerPoint memo
```

## Financial model

| Tab | Contents |
|---|---|
| READ ME | Model guide, assumption log, modelling notes |
| INPUTS | Single source of truth for every hardcoded assumption |
| REVENUE BUILD | Bottom-up model across three revenue streams |
| P&L | Income statement FY2024-FY2029 |
| BALANCE SHEET | Assets, liabilities and equity, balancing every year |
| CASH FLOW | Operating, investing and free cash flow to the firm |
| DCF | WACC, terminal value, enterprise value and equity bridge |
| SENSITIVITY | Two-variable tables and bull, base and bear scenarios |
| CHECKS | Integrity checks that must all pass before outputs are used |

Design choices worth noting: IFRS 9-style loan loss provisions run through the P&L, the terminal value uses the Gordon Growth Model with a check that growth stays below WACC, and a wholesale credit line acts as the balancing item with its reasoning documented.

## Key assumptions

| Assumption | Value | Basis |
|---|---|---|
| Risk-free rate | 16.5% | CBN 364-day T-bill, 2024 |
| Equity risk premium | 6.0% | Damodaran emerging-market premium, 2024 |
| Country risk premium | 4.5% | Nigeria sovereign CDS spread |
| Beta | 1.35 | Fintech estimate |
| Cost of equity | 29.1% | CAPM |
| WACC | 26.4% | 70% equity, 30% debt |
| Terminal growth rate | 4.5% | Long-run nominal GDP |
| Company income tax | 30% | CITA |
| NPL coverage ratio | 80% | IFRS 9 staging |

## Scenarios

| Scenario | Equity value (NGN) | Equity value (USD) | WACC | NPL ratio |
|---|---:|---:|---:|---:|
| Bear | -4.78B | -3.08M | 28.4% | 7.5% |
| **Base** | **8.24B** | **5.32M** | **26.4%** | **4.1%** |
| Bull | 29.95B | 19.32M | 24.4% | 2.5% |

Loan quality matters more than growth here: the bear case is negative even with reasonable revenue growth, because provisions and funding costs absorb the cash flow.

## Data layer and report

The SQL Server database separates raw model outputs from what the report reads:

- **staging:** `dim_years`, `revenue_build`, `pl_statement`, `balance_sheet`, `dcf_valuation`, `dcf_summary`, `scenarios`, `wacc_summary`
- **model:** `vw_revenue_summary`, `vw_pl_summary`, `vw_balance_sheet`, `vw_dcf_valuation`, `vw_scenarios`, `vw_wacc_components`
- **reporting:** `vw_executive_summary`

The Power BI report reads only the `model` and `reporting` views. Its four pages cover the executive summary, financial performance, DCF and valuation, and balance-sheet risk.

![DCF and valuation page](docs/assets/dcf-valuation.png)

## How to run

1. **Excel:** open `Model/NovaPay_DCF_Model_v1.2.xlsx`. Change blue cells on the INPUTS tab only, then confirm every row on CHECKS passes.
2. **SQL Server:** in SSMS, run `SQL SCRIPTS/NovaPay Table Creation.sql`, then each `NovaPay_Populate_*.sql` script, then `NovaPay Create Model Views.sql`, and finally `NovaPay Final Data Integrity Check.sql`.
3. **Power BI:** open `Report/NovaPay Valuation Report IB Grade.pbix`, point the source at your SQL Server instance and refresh. A PDF export is in the same folder.

## Project structure

```text
novapay-dcf-valuation/
|-- Model/                 # Excel model (v1.2 is current)
|-- SQL SCRIPTS/           # table creation, population, views, integrity check
|-- Report/                # Power BI report (.pbix) and PDF export
|-- Presentation_Memo/     # 7-slide investment memo
`-- docs/assets/           # README images
```

## Limitations

- The company and its history are fictional, so the valuation shows method, not a market view.
- Data moves from Excel to SQL through populate scripts, so a change in the model needs the scripts re-run; there is no automated sync.
- Comparable-company analysis is referenced (Moniepoint, Paystack, PalmPay, Kuda, FairMoney, Carbon) but not built as a separate multiples valuation.

## About the author

Built by **Chidera Elijah Ibeh**, a Business Intelligence Analyst in Lagos working across SQL, Python, Power BI and Microsoft Fabric.

| Certification | Earned | Credential |
|---|---|---|
| Microsoft Certified: Fabric Data Engineer Associate (DP-700) | December 2026 | [Verify](https://learn.microsoft.com/en-us/users/elijahibeh-1354/credentials/certification/fabric-data-engineer-associate?tab=credentials-tab) |
| Microsoft Certified: Fabric Analytics Engineer Associate (DP-600) | November 2026 | [Verify](https://learn.microsoft.com/en-us/users/elijahibeh-1354/credentials/certification/fabric-analytics-engineer-associate?tab=credentials-tab) |
| Microsoft Certified: Machine Learning Operations Engineer Associate (AI-300) | October 2026 | [Verify](https://learn.microsoft.com/en-us/users/elijahibeh-1354/credentials/certification/operationalizing-machine-learning-and-generative-ai-solutions?tab=credentials-tab) |

[Portfolio](https://chidera-portfolio-rose.vercel.app/) | [LinkedIn](https://www.linkedin.com/in/elijah-ibeh) | [GitHub](https://github.com/Elijjjaaaahhhhh)
