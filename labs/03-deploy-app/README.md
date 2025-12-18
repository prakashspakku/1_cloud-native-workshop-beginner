# Lab 3: Deploy the App
Build, load into Kind, and deploy.

```bash
# Build images
cd app/gateway && docker build -t beginner/gateway:latest .
cd ../orders && docker build -t beginner/orders:latest .

# Load into Kind
../../../scripts/load-images-kind.sh beginner/gateway:latest beginner/orders:latest

# Deploy manifests
kubectl apply -f ../02-k8s-basics/k8s/
```
