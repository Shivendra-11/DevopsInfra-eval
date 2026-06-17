# D3 — CI Pipeline — Proof

## Green run (local CI equivalent)

See `act-run.log` — ruff lint + pytest pass (exit 0).

## Failure demo

See `broken-commit-run.log` — ruff catches syntax error in `app/bad.py` (exit non-zero).

## Workflow

`.github/workflows/ci.yml`: lint → test (matrix 3.11+3.12) → build-image with GHA cache.
