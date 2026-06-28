# AGENTS.md — BankInsight Codex Instructions

## Project identity
BankInsight is an AI-powered banking performance analytics and forecasting platform for management analysis and peer benchmarking.

## V1.0 frozen scope
Build only the following five core capabilities first:
1. Time Series Analysis
2. Peer Benchmark Analysis
3. Driver Attribution Analysis
4. Key Indicator Forecasting
5. AI Management Report Generation

Do not implement OCR, permission system, multi-tenant architecture, advanced dashboards, workflow approvals, or complex Agent automation in V1.0 unless explicitly requested.

## Architecture principles
- Keep annual report extraction and analytics loosely coupled.
- All analysis must depend on the unified indicator layer, not raw financial statement rows.
- Preserve the layered design:
  - Data Layer
  - Indicator Engine
  - Analytics Engine
  - Forecast Engine
  - AI Report Engine
- Use PostgreSQL as the primary database.
- Keep Python business logic modular and testable.

## Recommended stack for the first runnable MVP
- Backend: Python 3.11+, FastAPI, SQLAlchemy 2.x, Pydantic v2
- Database: PostgreSQL 15+
- Frontend prototype: simple HTML first; later React/Next.js if requested
- Testing: pytest
- Formatting: black + ruff
- Type checking: mypy where practical

## Coding standards
- Prefer small modules and single-responsibility classes.
- Avoid hidden business formulas inside endpoints.
- Place formula logic under `backend/app/engines/indicator_engine`.
- Place analytics logic under `backend/app/engines/analytics_engine`.
- Place forecast logic under `backend/app/engines/forecast_engine`.
- Place AI report assembly under `backend/app/engines/report_engine`.
- Every new model/table should align with `database/schema_v0_1.sql` unless a migration is explicitly required.
- Add tests for every non-trivial calculation.

## Business rules
- Core indicators: ROE, ROA, NIM, NII, Cost Income Ratio, Credit Cost, Non-interest Income Ratio, CET1 Ratio, RWA.
- NII drivers must include asset yield and liability cost components, especially loan yield, investment yield, deposit cost, and interbank liability cost.
- Forecasting v1 should support:
  - statistical forecast based on historical indicator series
  - driver-based forecast based on key business drivers
  - scenario labels: baseline, optimistic, stress
- AI report v1 should produce a structured management analysis report containing executive summary, time-series review, peer benchmark, attribution, forecast, and management suggestions.

## Validation commands
When possible, run:
```bash
python -m pytest
python -m ruff check .
python -m black --check .
```
If dependencies are missing, document the missing dependency and continue with code changes.

## Delivery style
For each task, return:
1. Summary of implemented changes
2. Files changed
3. How to run or test
4. Known limitations / next tasks
