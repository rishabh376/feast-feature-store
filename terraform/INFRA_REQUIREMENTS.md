# Infrastructure Requirements - feast-feature-store

**Use Case:** Online/offline feature store with Redis

## Compute
- Kubernetes cluster (K3s / EKS / AKS / GKE)
- Minimum nodes: 1 x 2vCPU / 4GB
- CPU per pod: 200m request / 1000m limit
- Memory per pod: 256Mi request / 1Gi limit
- Replicas: 2-10 (HPA)

## Storage
- Model registry: 5GB PVC (MinIO / S3)
- Feature store: Redis 256MB

## Network
- Ingress controller (nginx / traefik)
- Service type: ClusterIP
- TLS: cert-manager recommended

## Dependencies
- MLflow tracking server
- MinIO / S3 compatible storage
- Prometheus
- Grafana

## Free Tier Options
- Oracle Cloud Always Free: 4 ARM OCPUs, 24GB RAM - FREE
- Fly.io: 3 shared VMs - FREE
- Render/Railway: $5 free credit

## Cost Estimate
**$0/month** Oracle Always Free (24GB RAM fits)
GPU optional: $0.35/hr on RunPod

## Setup Steps
1. `terraform init`
2. `terraform plan -out=tfplan`
3. `terraform apply tfplan`
4. `kubectl get pods -n feast-feature-store`
5. `kubectl port-forward svc/feast-feature-store 8080:80 -n feast-feature-store`

## Scaling
HPA configured: 70% CPU target, 2-10 pods

## Disaster Recovery
RTO 15m, RPO 1h. Backup with Velero.
