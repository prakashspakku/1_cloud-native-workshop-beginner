# Lab 4: Access & Service Discovery
Learn to reach Services and discover other services.

```bash
# Port-forward to the gateway Service
kubectl -n workshop port-forward svc/gateway 8080:80
curl http://localhost:8080/
curl http://localhost:8080/orders

# Discover Services inside the cluster
kubectl -n workshop exec deploy/gateway -- sh -c "nslookup orders.workshop.svc.cluster.local || getent hosts orders"
```
