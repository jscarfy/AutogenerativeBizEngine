# Autogenerative Biz Engine 🚀

自動化 KPI 決策引擎：以 exporter + Prometheus 指標決定 **SCALE / HOLD**，並輸出投資等級的可觀測性。

## 快速開始
```bash
# 本機（已有 LaunchAgent Prometheus 在 :9091）
bin/bizctl status
bin/bizstatus            # 讀 :9091

# Docker 版本 Prometheus（:9090）
docker-compose up -d     # 啟動 Prometheus（與本機 9091 可並存）
PORT=9090 bin/bizstatus  # 從 docker 版 Prometheus 讀值
指標
•autogen_biz_scale_ready (1=SCALE, 0=HOLD)
•autogen_biz_payback_months
•autogen_biz_kpi_improvement_pct

商業模式（建議）
•SaaS：$99–$499/月（依公司規模與資料量）
•On-Prem 授權：$3,000–$15,000 一次性
•White-label API：$5,000–$20,000 + 年維護
•顧問專案：$10k–$30k（客製 KPI 與報表）

