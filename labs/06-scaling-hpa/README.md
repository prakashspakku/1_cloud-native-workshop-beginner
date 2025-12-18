# Lab 6: Scaling with HPA
Install metrics-server and create an HPA for the gateway.

```bash
kubectl apply -f metrics-server.yaml
kubectl apply -f hpa.yaml

# Generate CPU load
kubectl -n workshop exec deploy/gateway -- sh -c "for i in $(seq 1 50); do wget -qO- localhost:8080/cpu?ms=200 >/dev/null; done"

kubectl -n workshop get hpa,pods -w
```
