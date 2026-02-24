# 🚀 Minikube + Kubernetes + Nginx Setup (GitHub Codespaces)

This project demonstrates how to **run a Docker image inside a Kubernetes cluster** using **Minikube** — all inside **GitHub Codespaces**.
It automatically sets up Minikube, deploys your app, and exposes it on **port 3000** for easy browser access.

---

## 📁 Project Structure

```
.
├── .devcontainer/
│   ├── devcontainer.json
│   └── setup.sh
├── k8s/
│   ├── deployment.yaml
│   └── service.yaml
└── README.md
```

---

## ⚙️ What Happens Automatically

When the Codespace starts:

1.  **Minikube** starts with Docker as the driver.
2.  **Kubernetes manifests** are applied:
    *   `deployment.yaml` → creates the Nginx pods
    *   `service.yaml` → exposes Nginx as a NodePort
3.  **Port-forwarding** automatically maps:
    *   Container port `80` → Browser port `30000`

---

## 🧠 Understanding the Components

### 🟢 Deployment (`deployment.yaml`)

Defines how the **Nginx container** runs inside Kubernetes.

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-app
spec:
  replicas: 2
  selector:
    matchLabels:
      app: nginx-app
  template:
    metadata:
      labels:
        app: nginx-app
    spec:
      containers:
      - name: nginx-app
        image: nginx:latest
        ports:
        - containerPort: 80
```

---

### 🔵 Service (`service.yaml`)

Exposes your Deployment to the outside world.

```yaml
apiVersion: v1
kind: Service
metadata:
  name: nginx-app-service
spec:
  type: NodePort
  selector:
    app: nginx-app
  ports:
    - protocol: TCP
      port: 80
      targetPort: 80
      nodePort: 30000
```

*   `type: NodePort` — allows access from outside Minikube
*   `nodePort: 30000` — must be between 30000–32767

---

## 🧩 Useful Commands

### 🌐 Cluster Info

```bash
minikube status
```

> Shows if Minikube, kubelet, and apiserver are running.

---

### 🧱 Nodes (Master + Workers)

```bash
kubectl get nodes
```

> Lists all cluster nodes (Minikube master and worker nodes).
> You’ll typically see something like:

```
NAME           STATUS   ROLES           AGE   VERSION
minikube       Ready    control-plane   2m    v1.32.0
minikube-m02   Ready    <none>          2m    v1.32.0
minikube-m03   Ready    <none>          2m    v1.32.0
```

---

### 📦 Pods

```bash
kubectl get pods -o wide
```

> Lists all pods with more details (node placement, IP, etc.)

### 🧭 Services

```bash
kubectl get svc
```

> Shows how your app is exposed and which ports are open.

---

### 🌍 Accessing Your App

You can access your app in **two ways**:

#### ✅ Option 1: Browser (recommended)

VS Code → **Ports tab** → Find port `3000` → Click **Open in Browser**

#### 🧪 Option 2: curl (inside Codespace terminal)

```bash
curl 192.168.49.2:30080
```

---

### 🔄 Redeploy After Making Changes

If you update your image or YAML files:

```bash
kubectl apply -f k8s/
```

or simply:

```bash
kubectl rollout restart deployment nginx-app
```

---

## 🧹 Cleanup

When you’re done and want to save space:

```bash
minikube stop
minikube delete
```

---

## 🧭 Quick Recap

| Task               | Command                                     | Description                        |
| ------------------ | ------------------------------------------- | ---------------------------------- |
| Start cluster      | `minikube start --driver=docker`            | Launches Minikube inside Codespace |
| Check status       | `minikube status`                           | Verifies all components are up     |
| List nodes         | `kubectl get nodes`                         | Shows master + worker nodes        |
| List pods          | `kubectl get pods -o wide`                  | Shows all app pods                 |
| List services      | `kubectl get svc`                           | Shows exposed ports                |
| Restart deployment | `kubectl rollout restart deployment <name>` | Restarts app                       |
| Stop cluster       | `minikube stop`                             | Halts Minikube                     |
| Delete cluster     | `minikube delete`                           | Cleans up everything               |

---

## 💡 Notes

* NodePorts must be between **30000–32767**
* Minikube IP can be checked anytime with:

  ```bash
  minikube ip
  ```
* If `kubectl` says “no route to host”, run:

  ```bash
  minikube update-context
  ```

---

