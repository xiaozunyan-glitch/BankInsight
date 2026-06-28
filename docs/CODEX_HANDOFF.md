# BankInsight × Codex 工程交接说明

## 1. 目标
把 BankInsight v0.1 从“项目设计包”推进为“可运行 MVP”。Codex 需要基于本仓库已有设计，优先实现后端数据模型、指标引擎、分析引擎、预测引擎和报告引擎。

## 2. 当前资产
- `README.md`：项目定位与核心功能
- `database/schema_v0_1.sql`：PostgreSQL 数据库表结构
- `database/seed_v0_1.sql`：核心指标与同业组种子数据
- `docs/BANKINSIGHT_PROJECT_BLUEPRINT_V0_1.md`：项目蓝图
- `prototype/bankinsight_prototype_v0_1.html`：静态原型页面
- `prototype/architecture_v0_1.mmd`：架构图
- `AGENTS.md`：Codex 工程约束与执行规则

## 3. V1.0 冻结范围
V1.0 只做五项：

1. 时间序列分析
2. 同业对标分析
3. 归因分析
4. 关键指标预测
5. AI 自动经营分析报告

暂不做：OCR、多租户、权限、审批流、复杂 Agent、生产级前端。

## 4. 推荐第一阶段实现路径

### Step 1：后端工程初始化
建立：

```text
backend/
  app/
    api/
    core/
    db/
    models/
    schemas/
    engines/
      indicator_engine/
      analytics_engine/
      forecast_engine/
      report_engine/
  tests/
```

目标：FastAPI 能启动，健康检查接口可用。

### Step 2：数据库接入
- 用 SQLAlchemy 定义与 `schema_v0_1.sql` 对齐的 ORM 模型。
- 提供数据库初始化脚本。
- 提供 seed 数据加载方式。

### Step 3：指标引擎 v0.2
先实现核心指标：
- ROE
- ROA
- NIM
- NII
- COST_INCOME_RATIO
- CREDIT_COST
- NON_INTEREST_INCOME_RATIO
- CET1_RATIO

要求：
- 指标公式集中配置，不散落在 API 中。
- 能批量计算某银行某期间的核心指标。

### Step 4：分析引擎 v0.3
实现：
- 同比、环比、CAGR
- 趋势标签
- 简单异常识别
- 同业均值、中位数、排名、百分位

### Step 5：预测引擎 v0.4
先实现两类预测：
- 简单统计预测：moving average / linear trend
- 简单 driver forecast：基于贷款收益率、投资收益率、存款成本率、资产规模等驱动因子推导 NII/NIM

### Step 6：AI 报告引擎 v0.5
先不调用外部大模型，先实现模板化 Markdown 报告：
- Executive Summary
- Time Series Review
- Peer Benchmark
- Driver Attribution
- Forecast Outlook
- Management Suggestions

后续再接入大模型润色和深度分析。

## 5. 给 Codex 的首个任务 Prompt

```text
You are working on the BankInsight project. Read README.md, AGENTS.md, docs/BANKINSIGHT_PROJECT_BLUEPRINT_V0_1.md, database/schema_v0_1.sql, and database/seed_v0_1.sql first.

Implement the first runnable backend MVP skeleton:
1. Create a FastAPI backend under backend/.
2. Add SQLAlchemy database setup aligned with database/schema_v0_1.sql.
3. Add Pydantic schemas for Bank, ReportingPeriod, Indicator, IndicatorValue.
4. Add health check endpoint: GET /health.
5. Add basic indicator list endpoint: GET /api/v1/indicators.
6. Add a minimal pytest test for health check.
7. Add requirements.txt or pyproject.toml.
8. Update README.md with local run instructions.

Keep the implementation simple, modular, and aligned with AGENTS.md. Do not implement OCR, auth, frontend rewrite, or multi-tenant features.
```

## 6. 第二个任务 Prompt

```text
Implement Indicator Engine v0.2 for BankInsight.

Context:
- Use the database schema and indicators already defined.
- Formula logic must live in backend/app/engines/indicator_engine/.

Requirements:
1. Implement formula functions for ROE, ROA, NIM, NII, Cost Income Ratio, Credit Cost, Non-interest Income Ratio, CET1 Ratio.
2. Provide a service that calculates indicators for one bank and one period from financial_values.
3. Store results in indicator_values.
4. Add unit tests using sample data.
5. Add an endpoint POST /api/v1/indicators/calculate.

Do not over-engineer. Make formulas easy to update later.
```

## 7. 第三个任务 Prompt

```text
Implement Analytics Engine v0.3 for BankInsight.

Requirements:
1. Time-series analysis: yoy, qoq, 3-year CAGR, trend label, anomaly flag.
2. Peer benchmark: peer average, median, rank, percentile, gap to peer average.
3. Store outputs in time_series_analysis_results and benchmark_results.
4. Add endpoints for reading analysis results.
5. Add tests for ranking, percentile, and CAGR calculations.
```

## 8. 第四个任务 Prompt

```text
Implement Forecast Engine v0.4 for BankInsight.

Requirements:
1. Statistical forecast using moving average and linear trend.
2. Driver forecast for NIM/NII using asset yield and liability cost drivers.
3. Store outputs in forecast_results.
4. Support scenario labels: baseline, optimistic, stress.
5. Add tests and example data.
```
