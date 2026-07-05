# feast-feature-store

> Online/offline feature store with Redis

**Domain:** mlops | **Complexity:** intermediate | **Stack:** Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO

| | |
|---|---|
| Use case | Online/offline feature store with Redis |
| Pain point | Training-serving skew caused 12% accuracy drop in prod |
| Success metric | Consistent features, 0 skew |
| Cost | $0/mo on Neon |

## Why this exists

Training-serving skew caused 12% accuracy drop in prod. Online/offline feature store with Redis

## Quick start

```bash
docker build -t feast-feature-store:local .
docker run -p 8080:8080 feast-feature-store:local
curl http://localhost:8080/healthz
```

## Architecture

```
GitHub CI -> GHCR -> K8s -> Prometheus -> Grafana
     ^                         |
   FluxCD <--------------------+
```

See `docs/ARCHITECTURE.md`

## Infrastructure

Full spec: `terraform/INFRA_REQUIREMENTS.md`

TL;DR: K8s cluster, 2-10 pods HPA, $0 on Neon

## Docs

- `docs/ARCHITECTURE.md` - components, tradeoffs
- `docs/DESIGN_DISCUSSION.md` - how we decided to build this
- `docs/DEPLOYMENT.md` - GitOps, rollback
- `docs/SECURITY.md` - threat model
- `docs/TROUBLESHOOTING.md` - 3am runbook
- `terraform/INFRA_REQUIREMENTS.md` - **infra: CPU/RAM/storage/cost**

Interview prep: `interview/`
