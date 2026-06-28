-- BankInsight Database Schema v0.1
-- PostgreSQL

CREATE TABLE banks (
    bank_id BIGSERIAL PRIMARY KEY,
    bank_code VARCHAR(50) NOT NULL UNIQUE,
    bank_name_cn VARCHAR(200) NOT NULL,
    bank_name_en VARCHAR(200),
    bank_type VARCHAR(50),
    country VARCHAR(50) DEFAULT 'China',
    is_listed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reporting_periods (
    period_id BIGSERIAL PRIMARY KEY,
    fiscal_year INT NOT NULL,
    fiscal_quarter INT,
    period_type VARCHAR(20) NOT NULL CHECK (period_type IN ('Q1','H1','Q3','FY')),
    start_date DATE,
    end_date DATE,
    UNIQUE (fiscal_year, period_type)
);

CREATE TABLE data_sources (
    source_id BIGSERIAL PRIMARY KEY,
    source_type VARCHAR(50) NOT NULL,
    source_name VARCHAR(300),
    source_url TEXT,
    file_path TEXT,
    source_version VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE statement_types (
    statement_type_id BIGSERIAL PRIMARY KEY,
    statement_code VARCHAR(50) NOT NULL UNIQUE,
    statement_name_cn VARCHAR(100) NOT NULL,
    statement_name_en VARCHAR(100)
);

CREATE TABLE financial_items (
    item_id BIGSERIAL PRIMARY KEY,
    item_code VARCHAR(100) NOT NULL UNIQUE,
    item_name_cn VARCHAR(200) NOT NULL,
    item_name_en VARCHAR(200),
    statement_code VARCHAR(50) NOT NULL,
    item_category VARCHAR(100),
    unit VARCHAR(50) DEFAULT 'CNY mn',
    value_type VARCHAR(50) DEFAULT 'amount',
    is_driver_item BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE TABLE financial_values (
    value_id BIGSERIAL PRIMARY KEY,
    bank_id BIGINT NOT NULL REFERENCES banks(bank_id),
    period_id BIGINT NOT NULL REFERENCES reporting_periods(period_id),
    item_id BIGINT NOT NULL REFERENCES financial_items(item_id),
    source_id BIGINT REFERENCES data_sources(source_id),
    value NUMERIC(28, 8) NOT NULL,
    currency VARCHAR(10) DEFAULT 'CNY',
    consolidation_scope VARCHAR(50) DEFAULT 'consolidated',
    accounting_standard VARCHAR(50) DEFAULT 'IFRS/CAS',
    data_quality_score NUMERIC(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (bank_id, period_id, item_id, consolidation_scope)
);

CREATE TABLE indicators (
    indicator_id BIGSERIAL PRIMARY KEY,
    indicator_code VARCHAR(100) NOT NULL UNIQUE,
    indicator_name_cn VARCHAR(200) NOT NULL,
    indicator_name_en VARCHAR(200),
    indicator_category VARCHAR(100) NOT NULL,
    unit VARCHAR(50),
    direction VARCHAR(20) CHECK (direction IN ('higher_better','lower_better','neutral')),
    description TEXT,
    is_core BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE indicator_formulas (
    formula_id BIGSERIAL PRIMARY KEY,
    indicator_id BIGINT NOT NULL REFERENCES indicators(indicator_id),
    formula_text TEXT NOT NULL,
    formula_version VARCHAR(50) NOT NULL DEFAULT 'v1',
    effective_from DATE,
    effective_to DATE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE indicator_values (
    indicator_value_id BIGSERIAL PRIMARY KEY,
    bank_id BIGINT NOT NULL REFERENCES banks(bank_id),
    period_id BIGINT NOT NULL REFERENCES reporting_periods(period_id),
    indicator_id BIGINT NOT NULL REFERENCES indicators(indicator_id),
    formula_id BIGINT REFERENCES indicator_formulas(formula_id),
    value NUMERIC(28, 8) NOT NULL,
    unit VARCHAR(50),
    calculation_status VARCHAR(50) DEFAULT 'calculated',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (bank_id, period_id, indicator_id)
);

CREATE TABLE peer_groups (
    peer_group_id BIGSERIAL PRIMARY KEY,
    peer_group_code VARCHAR(100) NOT NULL UNIQUE,
    peer_group_name_cn VARCHAR(200) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE peer_group_members (
    peer_group_member_id BIGSERIAL PRIMARY KEY,
    peer_group_id BIGINT NOT NULL REFERENCES peer_groups(peer_group_id),
    bank_id BIGINT NOT NULL REFERENCES banks(bank_id),
    role VARCHAR(50) DEFAULT 'member',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (peer_group_id, bank_id)
);

CREATE TABLE time_series_analysis_results (
    result_id BIGSERIAL PRIMARY KEY,
    bank_id BIGINT NOT NULL REFERENCES banks(bank_id),
    indicator_id BIGINT NOT NULL REFERENCES indicators(indicator_id),
    period_id BIGINT NOT NULL REFERENCES reporting_periods(period_id),
    yoy_change NUMERIC(28, 8),
    qoq_change NUMERIC(28, 8),
    cagr_3y NUMERIC(28, 8),
    trend_label VARCHAR(50),
    anomaly_flag BOOLEAN DEFAULT FALSE,
    analysis_comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE benchmark_results (
    benchmark_result_id BIGSERIAL PRIMARY KEY,
    bank_id BIGINT NOT NULL REFERENCES banks(bank_id),
    peer_group_id BIGINT NOT NULL REFERENCES peer_groups(peer_group_id),
    period_id BIGINT NOT NULL REFERENCES reporting_periods(period_id),
    indicator_id BIGINT NOT NULL REFERENCES indicators(indicator_id),
    bank_value NUMERIC(28, 8),
    peer_avg_value NUMERIC(28, 8),
    peer_median_value NUMERIC(28, 8),
    rank_no INT,
    percentile NUMERIC(8, 4),
    gap_to_peer_avg NUMERIC(28, 8),
    benchmark_comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE attribution_models (
    attribution_model_id BIGSERIAL PRIMARY KEY,
    model_code VARCHAR(100) NOT NULL UNIQUE,
    model_name_cn VARCHAR(200) NOT NULL,
    target_indicator_id BIGINT NOT NULL REFERENCES indicators(indicator_id),
    model_type VARCHAR(50) NOT NULL,
    driver_tree_json JSONB NOT NULL,
    version VARCHAR(50) DEFAULT 'v1',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE attribution_results (
    attribution_result_id BIGSERIAL PRIMARY KEY,
    attribution_model_id BIGINT NOT NULL REFERENCES attribution_models(attribution_model_id),
    bank_id BIGINT NOT NULL REFERENCES banks(bank_id),
    period_id BIGINT NOT NULL REFERENCES reporting_periods(period_id),
    base_period_id BIGINT REFERENCES reporting_periods(period_id),
    target_change NUMERIC(28, 8),
    driver_code VARCHAR(100) NOT NULL,
    driver_name_cn VARCHAR(200),
    contribution_value NUMERIC(28, 8),
    contribution_pct NUMERIC(12, 8),
    explanation TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE forecast_models (
    forecast_model_id BIGSERIAL PRIMARY KEY,
    model_code VARCHAR(100) NOT NULL UNIQUE,
    model_name_cn VARCHAR(200) NOT NULL,
    model_type VARCHAR(50) NOT NULL CHECK (model_type IN ('statistical','driver','scenario')),
    target_indicator_id BIGINT REFERENCES indicators(indicator_id),
    model_config_json JSONB,
    version VARCHAR(50) DEFAULT 'v1',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE forecast_results (
    forecast_result_id BIGSERIAL PRIMARY KEY,
    forecast_model_id BIGINT NOT NULL REFERENCES forecast_models(forecast_model_id),
    bank_id BIGINT NOT NULL REFERENCES banks(bank_id),
    target_indicator_id BIGINT NOT NULL REFERENCES indicators(indicator_id),
    base_period_id BIGINT NOT NULL REFERENCES reporting_periods(period_id),
    forecast_period_id BIGINT NOT NULL REFERENCES reporting_periods(period_id),
    scenario VARCHAR(50) DEFAULT 'baseline',
    forecast_value NUMERIC(28, 8),
    lower_bound NUMERIC(28, 8),
    upper_bound NUMERIC(28, 8),
    confidence_score NUMERIC(8, 4),
    model_error_mape NUMERIC(8, 4),
    forecast_comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ai_reports (
    report_id BIGSERIAL PRIMARY KEY,
    bank_id BIGINT NOT NULL REFERENCES banks(bank_id),
    period_id BIGINT NOT NULL REFERENCES reporting_periods(period_id),
    report_type VARCHAR(100) DEFAULT 'management_analysis',
    report_title VARCHAR(300),
    executive_summary TEXT,
    report_content_json JSONB,
    report_markdown TEXT,
    generated_by VARCHAR(100) DEFAULT 'BankInsight AI',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_financial_values_bank_period ON financial_values(bank_id, period_id);
CREATE INDEX idx_indicator_values_bank_period ON indicator_values(bank_id, period_id);
CREATE INDEX idx_benchmark_results_bank_period ON benchmark_results(bank_id, period_id);
CREATE INDEX idx_forecast_results_bank_period ON forecast_results(bank_id, base_period_id, forecast_period_id);
