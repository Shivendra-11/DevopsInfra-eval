# D6 — Observability — Proof

## Local service verification

`/metrics` endpoint returns Prometheus format (see `metrics-proof.log`).

Structured JSON logs emitted via structlog on each request.

## Full stack

Requires Docker for Prometheus + Grafana compose:

```bash
docker compose -f docker-compose.obs.yml up -d --build
./load.sh
```

## URLs

- Metrics: http://localhost:8000/metrics
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3000
