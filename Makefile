SHELL := /bin/bash

up:
docker compose up -d

down:
docker compose down

status:
@bin/bizstatus || true
@PORT=9090 bin/bizstatus || true
@echo "Prom: http://127.0.0.1:9090  Grafana: http://127.0.0.1:3000  AM: http://127.0.0.1:9093"

strict:
bin/bizctl strict
@bin/bizstatus || true

loose:
bin/bizctl loose
@bin/bizstatus || true

hold:
@PL="${HOME}/Library/LaunchAgents/com.scarfy.biz_exporter.plist"; \
plutil -replace EnvironmentVariables -json '{ \
 "BIZ_PORT":"9199","BIZ_POC_COUNT":"2","BIZ_AVG_MRR_PER_POC":"6000", \
 "BIZ_NEW_MRR_ESTIMATE":"9000","BIZ_CAPEX_THIS_MONTH":"4000","BIZ_OPEX_THIS_MONTH":"250", \
 "BIZ_KPI_IMPROVEMENT_PCT":"10","BIZ_MIN_KPI_IMPROVEMENT_PCT":"20","BIZ_MAX_PAYBACK_MONTHS":"2" }' $$PL; \
launchctl unload $$PL 2>/dev/null || true; \
launchctl load $$PL; \
launchctl kickstart -k "gui/`id -u`/com.scarfy.biz_exporter"; \
bin/bizstatus || true

scale:
bin/bizctl strict

clean:
@echo "清理 docker 狀態與 dangling volumes"
docker compose down -v || true
docker system prune -f || true
