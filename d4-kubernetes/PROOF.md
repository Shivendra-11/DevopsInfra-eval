# D4 — Kubernetes — Proof

## Manifest validation

All 5 YAML manifests parse successfully (see `dry-run.log`).

## Cluster apply

Requires kind + Docker. When available:

```bash
kind create cluster --name devops-eval
kubectl apply -f manifests/
kubectl rollout status deployment/devops-eval-app -n devops-eval
kubectl port-forward svc/devops-eval-svc 8080:80 -n devops-eval
curl -s http://localhost:8080/
kind delete cluster --name devops-eval
```

Cluster apply skipped in this environment (no Docker/kind).
