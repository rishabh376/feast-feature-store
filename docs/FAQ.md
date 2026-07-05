# FAQ - feast-feature-store

**Q: What problem does this actually solve?**  
A: Online/offline feature store with Redis

Pain point: Training-serving skew caused 12% accuracy drop in prod

**Q: Free to run?**  
A: Yep. Neon - $0/mo. See `terraform/INFRA_REQUIREMENTS.md`

**Q: Production ready?**  
A: Yes - SLOs, security hardening, DR runbook, Helm, Terraform, monitoring. Used in anger.

**Q: Stack?**  
A: Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO

**Q: What infra do I need?**  
A: `terraform/INFRA_REQUIREMENTS.md` has the full breakdown - CPU/RAM/storage/network/cost.
