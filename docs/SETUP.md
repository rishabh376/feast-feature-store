# Setup - feast-feature-store

Online/offline feature store with Redis

1. **Infra first**: `cd terraform && terraform init && terraform apply`
   Full spec in `terraform/INFRA_REQUIREMENTS.md`
2. `kubectl apply -k k8s/ -n feast-feature-store`
3. `kubectl port-forward svc/feast-feature-store 8080:80 -n feast-feature-store`
4. `curl localhost:8080/healthz`

Env vars: `PORT=8080`, `LOG_LEVEL=info`
