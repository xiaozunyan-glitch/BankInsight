# BankInsight 项目基础设计 v0.1

## 1. 产品定位

BankInsight 是面向银行管理层经营分析、同业对标、归因分析、指标预测和自动报告生成的 AI 驱动平台。

核心目标不是简单展示财务报表，而是回答五个问题：

1. 经营表现发生了什么变化？
2. 相比同业处于什么位置？
3. 变化背后的核心驱动因素是什么？
4. 未来关键指标可能如何演变？
5. 管理层应重点关注什么？

## 2. V1.0 范围冻结

V1.0 只聚焦五项核心能力：

- Time Series Analysis：关键指标时间序列分析
- Peer Benchmark：同业对标分析
- Driver Attribution：经营指标归因分析
- Forecast：关键指标预测
- AI Report：自动经营分析报告

暂不纳入 V1.0：

- OCR 深度优化
- 股东信息分析
- 分部信息分析
- 现金流量表分析
- 权限体系
- 多租户
- 高级可视化大屏
- What-if Simulation

## 3. 系统分层架构

```text
Data Source Layer
  ├─ Annual Report PDF
  ├─ Excel Template
  ├─ Public Database
  └─ Manual Input
        ↓
Data Standard Layer
  ├─ Standard Financial Statement
  ├─ Standard Indicator Dictionary
  └─ Standard Period / Bank / Currency
        ↓
Indicator Engine
  ├─ Indicator Calculation
  ├─ Formula Management
  └─ Data Validation
        ↓
Analytics Engine
  ├─ Time Series Engine
  ├─ Peer Benchmark Engine
  ├─ Attribution Engine
  ├─ Forecast Engine
  └─ AI Insight Engine
        ↓
Application Layer
  ├─ Dashboard
  ├─ Analysis Workspace
  └─ Management Report
```

## 4. 数据模型设计原则

- 银行、期间、报表、字段、指标分离
- 原始字段值与计算指标值分离
- 报表数据与分析结果分离
- 指标公式版本化
- 预测结果、归因结果、报告结果可追溯

## 5. 核心实体

### 5.1 基础主数据

- banks：银行主表
- reporting_periods：报告期间
- peer_groups：同业组
- peer_group_members：同业组成员

### 5.2 数据层

- financial_items：标准财务字段字典
- financial_values：财务字段取数结果
- statement_types：报表类型
- data_sources：数据来源

### 5.3 指标层

- indicators：指标字典
- indicator_formulas：指标公式
- indicator_values：指标结果

### 5.4 分析层

- time_series_analysis_results：时间序列分析结果
- benchmark_results：同业对标结果
- attribution_models：归因模型定义
- attribution_results：归因结果
- forecast_models：预测模型定义
- forecast_results：预测结果
- ai_reports：AI 自动报告

## 6. 首批核心指标

### 盈利能力

- ROE
- ROA
- NIM
- NII
- Net Profit
- Operating Income
- Non-interest Income Ratio

### 效率与成本

- Cost Income Ratio
- Operating Expense

### 风险与减值

- Credit Cost
- Provision Expense
- NPL Ratio
- Provision Coverage Ratio

### 资本与规模

- Total Assets
- Total Loans
- Total Deposits
- RWA
- CET1 Ratio
- CAR

### NII Driver

- Loan Yield
- Investment Yield
- Interbank Asset Yield
- Interest-bearing Asset Yield
- Deposit Cost
- Wholesale Funding Cost
- Bond Funding Cost
- Interest-bearing Liability Cost

## 7. Forecast Engine 设计

V1.0 支持两类预测：

### 7.1 统计预测

基于历史指标时间序列，输出未来 1Q、2Q、4Q、FY 的预测值。

候选模型：

- Moving Average
- Exponential Smoothing
- Linear Trend
- ARIMA / SARIMA 预留

### 7.2 Driver 预测

基于核心驱动因子预测目标指标，例如：

```text
Loan Balance × Loan Yield
+ Investment Balance × Investment Yield
- Deposit Balance × Deposit Cost
= NII

NII + Fee Income - Expense - Provision - Tax
= Net Profit

Net Profit / Average Equity
= ROE
```

### 7.3 预测结果字段

- scenario：baseline / optimistic / stress
- forecast_horizon：1Q / 2Q / 4Q / FY
- forecast_value
- lower_bound
- upper_bound
- confidence_score
- model_name
- model_version

## 8. MVP 用户流程

```text
选择银行
  ↓
选择期间
  ↓
导入或确认标准数据
  ↓
计算核心指标
  ↓
查看趋势分析
  ↓
查看同业对标
  ↓
查看归因分析
  ↓
查看预测结果
  ↓
生成AI经营分析报告
```

## 9. 下一阶段开发顺序

### v0.2 指标引擎

- 指标字典初始化
- 指标公式解析
- 指标批量计算

### v0.3 时间序列分析

- 同比、环比、CAGR
- 趋势、拐点、异常值识别

### v0.4 同业对标

- Peer Group
- Ranking
- Percentile
- Gap Analysis

### v0.5 归因分析

- ROE Driver Tree
- NIM Attribution
- NII Attribution

### v0.6 预测引擎

- 统计预测
- Driver Forecast
- 预测归因

### v1.0 自动报告

- Executive Summary
- Management Findings
- Charts + Narrative
