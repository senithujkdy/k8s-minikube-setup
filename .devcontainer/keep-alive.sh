#!/bin/bash

echo "🌐 Starting port-forward in background..."
kubectl port-forward svc/nginx-app-service 3000:80 &
PORTFORWARD_PID=$!

echo "⏳ Waiting for port to be ready..."
sleep 2

echo "🔄 Starting health check to keep port registered..."
(while true; do curl -s http://localhost:3000 >/dev/null 2>&1; sleep 10; done) &
HEALTHCHECK_PID=$!

echo "✅ Background processes started!"
echo "   Port-forward PID: $PORTFORWARD_PID"
echo "   Health-check PID: $HEALTHCHECK_PID"
echo ""
echo "Port is ready! You can make it public in the Ports tab."
echo "Keeping processes alive..."

# Keep the shell running so processes don't exit
while true; do 
  sleep 3600
done