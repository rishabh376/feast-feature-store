# Interview Questions - feast-feature-store

**Online/offline feature store with Redis**

Pain: Training-serving skew caused 12% accuracy drop in prod
Metric: Consistent features, 0 skew


## Beginner

**Q1:** What problem does feast-feature-store solve for this project?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For model registry, the goal is to trace which model version is in production and why it was promoted. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q2:** Which two health endpoints would you explain first, and why?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For training-serving skew, the goal is to keep online and offline features consistent. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q3:** How would you describe drift detection in this project to a new teammate?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For drift detection, the goal is to alert when production data stops looking like training data. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q4:** What metric proves the project is working?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For inference latency, the goal is to protect p95 latency while serving changing traffic. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q5:** What is the safest first deployment path for this service?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For experiment tracking, the goal is to make training runs reproducible and comparable. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q6:** How would you test the happy path locally?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For rollback strategy, the goal is to promote and roll back model versions safely. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q7:** What failure would you expect first in production?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For model registry, the goal is to trace which model version is in production and why it was promoted. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q8:** Where do logs, metrics, and alerts fit in the design?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For training-serving skew, the goal is to keep online and offline features consistent. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q9:** What secret or credential should never be committed?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For drift detection, the goal is to alert when production data stops looking like training data. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q10:** How would you roll back if the first release breaks users?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For inference latency, the goal is to protect p95 latency while serving changing traffic. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q11:** What part of the stack matters most for the use case?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For experiment tracking, the goal is to make training runs reproducible and comparable. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

**Q12:** How would you explain the project in one interview minute?

**A:** For feast-feature-store, I would anchor the answer on the use case: Online/offline feature store with Redis. The project exists because Training-serving skew caused 12% accuracy drop in prod. The basic flow is commit, build, validate, deploy, observe, and rollback. For rollback strategy, the goal is to promote and roll back model versions safely. I would call it successful when we can show Consistent features, 0 skew with clear logs and metrics.

## Intermediate

**Q1:** How would you design feast-feature-store end to end for Online/offline feature store with Redis?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting model registry in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q2:** Where would you place the control for training-serving skew, and why there?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting training-serving skew in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q3:** What trade-off did the stack make compared with a managed service?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting drift detection in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q4:** How would you make the rollout safe for a busy production cluster?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting inference latency in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q5:** What alerts would you create from day one?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting experiment tracking in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q6:** How would you handle false positives or noisy failures?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting rollback strategy in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q7:** What would you measure before calling this production ready?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting model registry in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q8:** How would you secure the pipeline and runtime path?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting training-serving skew in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q9:** What data would you keep for audit or incident review?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting drift detection in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q10:** How would you scale this from one team to twenty teams?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting inference latency in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q11:** What operational runbook step would you automate first?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting experiment tracking in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

**Q12:** What is the hardest incident this design is likely to face?

**A:** I would design it as a mlops service around Python, MLflow, Feast, FastAPI, Seldon, Prometheus, Grafana, MinIO. The key is putting rollback strategy in the delivery path, then measuring whether it improves Consistent features, 0 skew. The trade-off is speed versus control: we should automate the common case, but keep an auditable exception path for real production pressure. My runbook would include deploy, rollback, alert triage, and the first three checks for the pain point: Training-serving skew caused 12% accuracy drop in prod.

## Expert

**Q1:** What architecture risk in feast-feature-store would you challenge first?

**A:** I would challenge bypass paths first. If model registry matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q2:** How would you prove training-serving skew cannot be bypassed under deploy pressure?

**A:** I would challenge bypass paths first. If training-serving skew matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q3:** How would you design multi-cluster or multi-region behavior?

**A:** I would challenge bypass paths first. If drift detection matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q4:** What is the failure mode if the control plane is unavailable?

**A:** I would challenge bypass paths first. If inference latency matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q5:** How would you set SLOs and error budgets for this project?

**A:** I would challenge bypass paths first. If experiment tracking matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q6:** What would you change to meet a strict compliance audit?

**A:** I would challenge bypass paths first. If rollback strategy matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q7:** How would you reduce blast radius for a compromised workload?

**A:** I would challenge bypass paths first. If model registry matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q8:** How would you debug a severe incident with partial telemetry?

**A:** I would challenge bypass paths first. If training-serving skew matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q9:** What cost or cardinality problem could appear at scale?

**A:** I would challenge bypass paths first. If drift detection matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q10:** How would you run a game day for this project?

**A:** I would challenge bypass paths first. If inference latency matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q11:** What should be build-vs-buy, and what should stay custom?

**A:** I would challenge bypass paths first. If experiment tracking matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.

**Q12:** How would you mentor a team to own this after handoff?

**A:** I would challenge bypass paths first. If rollback strategy matters, it needs ownership, policy-as-code, metrics, and a break-glass process that leaves evidence. At scale, I would separate control-plane failure from workload failure, test the recovery path, and define SLOs around the user impact of Online/offline feature store with Redis. The strong interview answer is not just the tool choice; it is how we prove Consistent features, 0 skew, limit blast radius, and learn from the next incident.
