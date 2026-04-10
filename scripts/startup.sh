#!/bin/bash

set -e

echo "🚀 Starting Kubernetes deployment..."

K8S_DIR="../k8s"

echo "📦 Applying ConfigMap..."
kubectl apply -f $K8S_DIR/redis-configmap.yaml

echo "🔐 Applying Secret..."
kubectl apply -f $K8S_DIR/redis-secret.yaml

echo "💾 Applying Persistent Volume Claim..."
kubectl apply -f $K8S_DIR/redis-pvc.yaml

echo "🧠 Deploying Redis..."
kubectl apply -f $K8S_DIR/redis-deployment.yaml

echo "🌐 Creating Redis Service..."
kubectl apply -f $K8S_DIR/redis-service.yaml

echo "⏳ Waiting for Redis pod..."
kubectl wait --for=condition=ready pod -l app=redis --timeout=120s

echo "🚀 Deploying FastAPI..."
kubectl apply -f $K8S_DIR/deployment.yaml

echo "🌐 Creating FastAPI Service..."
kubectl apply -f $K8S_DIR/service.yaml

if [ -f "$K8S_DIR/ingress.yaml" ]; then
  echo "🌍 Applying Ingress..."
  kubectl apply -f $K8S_DIR/ingress.yaml
fi

echo "⏳ Waiting for FastAPI pod..."
kubectl wait --for=condition=ready pod -l app=python-api --timeout=120s

echo "📊 Pods:"
kubectl get pods

echo "🌐 Services:"
kubectl get svc

echo "✅ Done!"
