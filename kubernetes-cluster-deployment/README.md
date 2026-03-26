# Kubernetes Cluster Deployment on AWS

**Agile and DevOps Course — Project 4**

A complete 3-node Kubernetes cluster deployed on AWS EC2 free-tier instances, with an Nginx web application deployed and verified via browser.

---

## Architecture

```
┌─────────────────────────────────────────┐
│           AWS EC2 (ap-south-1)          │
│                                         │
│  ┌─────────────┐   ┌─────────────────┐  │
│  │  k8s-master │   │  k8s-worker-1   │  │
│  │ 172.31.9.146│   │ 172.31.3.235    │  │
│  │control-plane│   │  nginx pod ✓    │  │
│  └──────┬──────┘   └─────────────────┘  │
│         │                               │
│         │          ┌─────────────────┐  │
│         └──────────│  k8s-worker-2   │  │
│                    │ 172.31.6.64     │  │
│                    │  nginx pod ✓    │  │
│                    └─────────────────┘  │
└─────────────────────────────────────────┘
```

## Tech Stack

| Component | Version |
|-----------|---------|
| OS | Ubuntu 24.04 LTS |
| Kubernetes | v1.28.15 |
| Container Runtime | Docker + containerd |
| Network Plugin | Flannel |
| Web App | Nginx |
| Instance Type | t2.micro (Free Tier) |

---

## Project Steps

1. **Launch EC2 Instances** — 1 master + 2 workers (t2.micro, Ubuntu 24.04)
2. **Configure Security Groups** — Ports 22, 6443, 2379-2380, 10250-10252, 30000-32767
3. **Install Docker + Kubernetes** — kubeadm, kubelet, kubectl v1.28 on all nodes
4. **Initialize Master** — kubeadm init + Flannel network plugin
5. **Join Workers** — kubeadm join on both worker nodes
6. **Deploy Web App** — Nginx deployment (2 replicas) + NodePort service
7. **Verify** — Nginx accessible at `http://<worker-ip>:30001` ✅

---

## Quick Setup

### Step 1 — Run on all 3 nodes
```bash
bash install-k8s.sh
```

### Step 2 — Run on master only
```bash
bash init-master.sh
```

### Step 3 — Run on each worker
```bash
bash join-worker.sh   # Edit token/hash first!
```

### Step 4 — Deploy the app
```bash
kubectl apply -f k8s-manifests/deployment.yaml
kubectl apply -f k8s-manifests/service.yaml
kubectl get pods -o wide
kubectl get svc webapp-service
```

### Step 5 — Access the app
```
http://<worker-public-ip>:30001
```

---

## Result

All 3 nodes `Ready`, 2 pods `Running`, Nginx accessible via browser.

```
NAME              STATUS   ROLES           VERSION
ip-172-31-3-235   Ready    <none>          v1.28.15
ip-172-31-6-64    Ready    <none>          v1.28.15
ip-172-31-9-146   Ready    control-plane   v1.28.15
```

---

*Project completed: March 26, 2026*
