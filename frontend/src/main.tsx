import React from 'react';
import { createRoot } from 'react-dom/client';
import './styles.css';

function App() {
  return (
    <main className="page">
      <section className="hero">
        <p className="eyebrow">BankInsight v0.2</p>
        <h1>AI驱动的银行经营分析与预测决策平台</h1>
        <p>核心能力：时间序列、同业对标、归因分析、关键指标预测、AI自动报告。</p>
      </section>
    </main>
  );
}

createRoot(document.getElementById('root')!).render(<App />);
