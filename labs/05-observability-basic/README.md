# Lab 5: Observability (Basic)
Deploy minimal Prometheus and Grafana to visualize metrics.

```bash
kubectl apply -f .
# Grafana access
kubectl -n workshop port-forward svc/grafana 3000:3000
# Login admin/admin
# Add Prometheus datasource: http://prometheus.workshop.svc.cluster.local:9090
```
