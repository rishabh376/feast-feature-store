# Operations Runbook - feast-feature-store

Online/offline feature store with Redis

**On-call? Read this first.**

## Deploy
```
kubectl apply -k k8s/ -n feast-feature-store
kubectl rollout status deploy/feast-feature-store -n feast-feature-store
```

## Rollback (when things go red)
```
./scripts/rollback.sh
# usually < 30sec
```

## Scale up NOW
```
kubectl scale deploy/feast-feature-store --replicas=10 -n feast-feature-store
```

## Logs
```
kubectl logs -l app=feast-feature-store -n feast-feature-store -f --tail=200
```

## Crashloop?
```
kubectl describe pod -l app=feast-feature-store -n feast-feature-store
kubectl logs <pod> --previous -n feast-feature-store
```
90% of the time: missing env var in ConfigMap.

## Metrics
`curl localhost:8080/metrics` or Grafana dashboard in `monitoring/`

## DR / Failover
See `docs/DISASTER_RECOVERY.md` - RTO 15m

We actually tested this. 11 min.
