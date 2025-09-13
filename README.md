# Come Learn With Oche — Week 4: Kubernetes Fundamentals

This repo is your hands‑on companion for Week 4.

## What you’ll learn
- K8s architecture (control plane, worker nodes)
- Core objects: Pods, Deployments, Services
- Namespaces & isolation
- kubectl basics & YAML manifests
- Deploying & scaling apps
- Service types: ClusterIP, NodePort, LoadBalancer
- Minikube lab

---

## Prereqs
- Docker (or a supported hypervisor)
- Minikube
- kubectl

Check:
```bash
docker --version
minikube version
kubectl version --client
```

---

## Quickstart

```bash
# 1) Start Minikube
minikube start --driver=docker

# 2) Create namespace
kubectl create ns clw4

# 3) Deploy the stack (Deployment + Service)
kubectl apply -k k8s/

# 4) Verify
kubectl -n clw4 get deploy,rs,pods,svc -o wide

# 5) Open the app
minikube service web-svc -n clw4 --url
# or:
curl http://$(minikube ip):30080

# 6) Scale up
kubectl -n clw4 scale deploy/web --replicas=5

# 7) Update image
kubectl -n clw4 set image deploy/web nginx=nginx:1.27-alpine
kubectl -n clw4 rollout status deploy/web

# 8) Roll back (if needed)
kubectl -n clw4 rollout undo deploy/web
```

### Bonus (LoadBalancer on Minikube)
```bash
minikube addons enable metrics-server
minikube tunnel   # leave running in a second terminal
kubectl -n clw4 patch svc web-svc -p '{"spec":{"type":"LoadBalancer"}}'
kubectl -n clw4 get svc web-svc -o wide
```

---

## Structure
```
.
├── k8s
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── namespace.yaml
│   └── kustomization.yaml
├── scripts
│   ├── deploy.sh
│   ├── scale.sh
│   ├── update.sh
│   ├── rollback.sh
│   ├── open.sh
│   └── cleanup.sh
├── .gitignore
├── LICENSE
└── README.md
```

---

## Git push (create your own repo)

```bash
git init
git add .
git commit -m "Week 4 — Kubernetes Fundamentals starter"
git branch -M main
git remote add origin <YOUR_GITHUB_REPO_URL>
git push -u origin main
```

---

## Troubleshooting
- **NodePort closed**: ensure port 30080 is free locally, or let Kubernetes pick one by removing `nodePort`.
- **Pods CrashLoopBackOff**: `kubectl -n clw4 describe pod <pod>` and `kubectl logs`.
- **Service not reachable**: `kubectl -n clw4 describe svc web-svc` then try `minikube service ... --url`.

> Built for teaching — Come Learn With Oche 👨🏾‍🏫
