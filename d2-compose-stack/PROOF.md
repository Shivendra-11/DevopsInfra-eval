# D2 — Docker Compose Stack — Proof

## Status

All deliverables built: `docker-compose.yml`, API, worker, DB seed, e2e test script.

## Verification

E2E test requires Docker. Run when Docker is available:

```bash
chmod +x tests/e2e_test.sh
./tests/e2e_test.sh
```

Expected flow:
1. `docker compose up -d --build`
2. `POST /jobs` → job_id
3. Worker logs `processed job {id}`
4. `GET /jobs/{id}` → status `processed`
5. `docker compose down -v`

## Teardown

```bash
docker compose down -v
```
