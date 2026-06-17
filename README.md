# DevOps-Infra Eval

Six-task DevOps/Infra evaluation harness (D1–D6) with React dashboard.

## Quick start

```bash
./install-devopsinfra.sh    # install agents, skill, dashboard deps
./serve-eval-dashboard.sh   # http://localhost:5173
```

In Cursor/Claude: `/devopsinfra-eval --task all --mode build+verify`

## Tasks

| Task | Folder | Description |
|------|--------|-------------|
| D1 | `d1-terraform/` | Terraform S3 + Lambda + API Gateway |
| D2 | `d2-compose-stack/` | FastAPI + Postgres + worker + E2E |
| D3 | `d3-ci-pipeline/` | GitHub Actions CI |
| D4 | `d4-kubernetes/` | kind + Kubernetes manifests |
| D5 | `d5-dev-env/` | devcontainer + Makefile bootstrap |
| D6 | `d6-observability/` | Prometheus + Grafana + metrics |

See `DEVOPSINFRA-EVAL-PLAN.md` for the full build plan and `EVAL-REPORT.md` for latest results.
