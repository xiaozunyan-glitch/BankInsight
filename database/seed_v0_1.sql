INSERT INTO statement_types(statement_code, statement_name_cn, statement_name_en) VALUES
('balance_sheet', '资产负债表', 'Balance Sheet'),
('income_statement', '利润表', 'Income Statement'),
('nii_driver', '净息差驱动明细', 'NII Driver Details');

INSERT INTO indicators(indicator_code, indicator_name_cn, indicator_name_en, indicator_category, unit, direction, description) VALUES
('ROE', '平均净资产收益率', 'Return on Equity', 'profitability', '%', 'higher_better', '净利润 / 平均净资产'),
('ROA', '平均总资产收益率', 'Return on Assets', 'profitability', '%', 'higher_better', '净利润 / 平均总资产'),
('NIM', '净息差', 'Net Interest Margin', 'profitability', '%', 'higher_better', '利息净收入 / 平均生息资产'),
('NII', '利息净收入', 'Net Interest Income', 'profitability', 'CNY mn', 'higher_better', '利息收入 - 利息支出'),
('COST_INCOME_RATIO', '成本收入比', 'Cost Income Ratio', 'efficiency', '%', 'lower_better', '业务及管理费 / 营业收入'),
('CREDIT_COST', '风险成本', 'Credit Cost', 'risk', '%', 'lower_better', '信用减值损失 / 平均贷款'),
('NON_INTEREST_INCOME_RATIO', '非息收入占比', 'Non-interest Income Ratio', 'income_structure', '%', 'neutral', '非息收入 / 营业收入'),
('CET1_RATIO', '核心一级资本充足率', 'CET1 Ratio', 'capital', '%', 'higher_better', '核心一级资本 / 风险加权资产'),
('RWA', '风险加权资产', 'Risk Weighted Assets', 'capital', 'CNY mn', 'neutral', '风险加权资产'),
('LOAN_YIELD', '贷款收益率', 'Loan Yield', 'nii_driver', '%', 'higher_better', '贷款利息收入 / 平均贷款'),
('INVESTMENT_YIELD', '投资收益率', 'Investment Yield', 'nii_driver', '%', 'higher_better', '投资利息收入 / 平均投资资产'),
('DEPOSIT_COST', '存款成本率', 'Deposit Cost', 'nii_driver', '%', 'lower_better', '存款利息支出 / 平均存款'),
('IB_LIABILITY_COST', '同业负债成本率', 'Interbank Liability Cost', 'nii_driver', '%', 'lower_better', '同业负债利息支出 / 平均同业负债');

INSERT INTO peer_groups(peer_group_code, peer_group_name_cn, description) VALUES
('joint_stock_banks', '股份制银行同业组', '招商、中信、兴业、平安等股份制银行'),
('large_state_banks', '国有大型银行同业组', '工农中建交邮储等国有大型银行');
