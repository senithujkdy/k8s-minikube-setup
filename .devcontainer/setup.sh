#!/bin/bash
set -e

echo "🧹 Cleaning up any existing Minikube cluster..."
minikube delete --all --purge || true

echo "🚀 Starting Minikube cluster..."
minikube start --driver=docker --nodes=1 --force
# minikube start --driver=docker --nodes=3 --force

docker run --rm --privileged multiarch/qemu-user-static --reset -p yes

echo "⏳ Waiting for Kubernetes API to be ready..."
until kubectl get nodes >/dev/null 2>&1; do
  sleep 5
  echo "   ...still waiting for API"
done
echo "✅ Kubernetes API is ready."

echo "📦 Applying Kubernetes manifests..."
kubectl apply -f /workspaces/codespaces-blank/k8s/deployment.yaml || true
kubectl apply -f /workspaces/codespaces-blank/k8s/service.yaml || true

echo "⏳ Giving cluster 20s to settle before checking pod readiness..."
sleep 20

echo "⏳ Waiting for pods to be ready (this may take a while)..."
kubectl get pods -A
kubectl wait --for=condition=ready pod -l app=emis-test-dev --timeout=300s || {
  echo "⚠️ Pods not found or not ready yet. Dumping diagnostics..."
  kubectl get all -A
  kubectl describe deployment emis-test-dev
}


# kubectl get nodes
# kubectl get pods -A
# kubectl get svc

echo "✅ Setup complete! keep-alive.sh will start port-forward..."