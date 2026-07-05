# Troubleshooting - feast-feature-store

**CrashLoopBackOff**  
`kubectl logs deploy/feast-feature-store -n feast-feature-store --previous`  
Usually missing env var. Check the ConfigMap.

**ImagePullBackOff**  
GHCR auth secret expired. `kubectl create secret docker-registry ...`

**500s spiking**  
Check `/metrics`, then Prometheus alerts. Usually downstream timeout.

**Latency p95 high**  
`kubectl get hpa -n feast-feature-store` - is it scaling? Check metrics-server.

**OOMKilled**  
Bump memory limit in `helm/feast-feature-store/values.yaml`. Then find the leak.

**Flux won't sync**  
`flux get kustomizations` - usually git repo URL rotated.
