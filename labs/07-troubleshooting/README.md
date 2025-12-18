# Lab 7: Troubleshooting
Common commands and patterns.

```bash
# Inspect
kubectl -n workshop get pods,svc
yaml kubectl -n workshop get deploy/gateway -o yaml | head

# Events & describe
kubectl -n workshop get events --sort-by=.metadata.creationTimestamp
kubectl -n workshop describe pod $(kubectl -n workshop get pods -l app=gateway -o jsonpath='{.items[0].metadata.name}')

# Logs & exec
kubectl -n workshop logs deploy/gateway -f
kubectl -n workshop exec deploy/gateway -- sh -c "env; ps -ef; netstat -tnlp"
```
