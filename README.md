# Cloud Native Workshop (Beginner) 🚀

A gentle, hands-on introduction to containers and Kubernetes. You’ll build and run a tiny 2-service app (Gateway + Orders), deploy it to a cluster, expose and call services, add basic monitoring, apply minimal security, and scale with HPA.

**Designed for absolute beginners**—no prior Kubernetes production experience required.

## 🎯 Learning outcomes
- Build container images and run locally
- Understand Kubernetes core objects (Namespace, Pod, Deployment, Service)
- Access services with `kubectl port-forward`
- Add basic monitoring (Prometheus + Grafana)
- Apply simple RBAC
- Scale with Horizontal Pod Autoscaler (HPA) using metrics-server
- Troubleshoot pods and services

## 🗓️ Suggested full-day agenda (6.5–7 hours)
1. **Containers 101** (45 min): Docker fundamentals, build & run
2. **Kubernetes 101** (75 min): Pods, Deployments, Services, Namespaces
3. **Lab: Deploy the app** (60 min)
4. **Access & Service Discovery** (45 min): `port-forward`, DNS in cluster
5. **Observability (basic)** (60 min): Prometheus + Grafana, verify metrics
6. **Security 101** (30 min): Service Accounts, small Role & RoleBinding
7. **Scaling with HPA** (60 min): Install metrics-server, create HPA, generate load
8. **Troubleshooting** (30 min): Logs, events, `describe`, `exec`
9. **Wrap-up & Q&A** (15 min)

## ⚙️ Prerequisites
- Local cluster (Kind or Minikube)
- Tools: `kubectl` (≥1.27), Docker/Podman; `helm` optional

> Tip: Use `setup/kind-cluster.yaml` to spin up a local Kind cluster.

## 🔗 Quick start
```bash
# 0) Create Kind cluster
kind create cluster --config setup/kind-cluster.yaml

# 1) Build images locally (Gateway + Orders)
cd labs/03-deploy-app
docker build -t beginner/gateway:latest app/gateway/
docker build -t beginner/orders:latest app/orders/

# 2) Load images into Kind (no external registry needed)
../../scripts/load-images-kind.sh beginner/gateway:latest beginner/orders:latest

# 3) Deploy k8s basics
kubectl apply -f labs/02-k8s-basics/k8s/

# 4) Access the Gateway via port-forward
kubectl -n workshop port-forward svc/gateway 8080:80
# In another terminal
curl http://localhost:8080/
curl http://localhost:8080/orders

# 5) Install metrics-server (for HPA)
kubectl apply -f labs/06-scaling-hpa/metrics-server.yaml

# 6) Create HPA
kubectl apply -f labs/06-scaling-hpa/hpa.yaml

# 7) Generate load (CPU) and watch scaling
kubectl -n workshop exec deploy/gateway -- sh -c "wget -qO- localhost:8080/cpu?ms=300" &
kubectl -n workshop get hpa,pods -w

# 8) Observability (Prometheus + Grafana)
kubectl apply -f labs/05-observability-basic/
kubectl -n workshop port-forward svc/grafana 3000:3000
# Visit http://localhost:3000 (admin/admin) and add Prometheus: http://prometheus.workshop.svc.cluster.local:9090
```

## 📁 Project structure
```
cloud-native-workshop-beginner/
├─ README.md
├─ LICENSE
├─ .gitignore
├─ setup/
│  ├─ kind-cluster.yaml
│  ├─ setup.sh
│  └─ cleanup.sh
├─ scripts/
│  ├─ common.sh
│  └─ load-images-kind.sh
├─ labs/
│  ├─ 01-containers-101/
│  ├─ 02-k8s-basics/
│  ├─ 03-deploy-app/
│  ├─ 04-access-and-discovery/
│  ├─ 05-observability-basic/
│  ├─ 06-scaling-hpa/
│  └─ 07-troubleshooting/
```

## 🧰 Notes
- We avoid Ingress/Service Mesh/GitOps/CI/CD/Chaos here to keep focus on fundamentals.
- Use `port-forward` for quick, local access; Ingress can come later.
- Images are loaded directly into Kind so you **don’t need** a registry.

## ✅ Next steps (optional, intermediate)
- Add NGINX Ingress and an Ingress resource
- Introduce Helm for packaging
- Bring in Service Mesh (Istio), GitOps (Argo CD), CI/CD (Tekton), and Chaos (LitmusChaos)

Happy learning! 🙌
