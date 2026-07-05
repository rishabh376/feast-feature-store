# Deployment - feast-feature-store

**Use case:** Online/offline feature store with Redis

## Infra requirements
→ `terraform/INFRA_REQUIREMENTS.md` - CPU/RAM/storage/network/cost breakdown

## GitOps
Flux watches `main`:
```
flux bootstrap github --owner=you --repository=feast-feature-store
```

## Rollback
```
./scripts/rollback.sh
# or
kubectl rollout undo deploy/feast-feature-store -n feast-feature-store
```
Usually < 30sec.

## Cost
Neon - $0/mo
