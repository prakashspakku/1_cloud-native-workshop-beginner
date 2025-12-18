# Lab 1: Containers 101
- Build images
- Run locally

```bash
# Gateway
cd ../03-deploy-app/app/gateway
docker build -t beginner/gateway:latest .
docker run --rm -p 8080:8080 beginner/gateway:latest
# In another terminal
curl http://localhost:8080/

# Orders
cd ../orders
docker build -t beginner/orders:latest .
docker run --rm -p 5000:5000 beginner/orders:latest
curl http://localhost:5000/orders
```
