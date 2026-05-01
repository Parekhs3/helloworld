#!/bin/bash

echo "============================================"
echo "   Starting Minikube and Deploying Everything"
echo "============================================"

# Start Minikube
echo "[1/7] Starting Minikube..."
minikube start

# Apply ConfigMap
echo "[2/7] Applying MySQL ConfigMap..."
kubectl apply -f k8s/mysql-configmap.yaml

# Apply PV and PVC
echo "[3/7] Applying PersistentVolume and PVC..."
kubectl apply -f k8s/mysql-pv.yaml
kubectl apply -f k8s/mysql-pvc.yaml

# Deploy MySQL
echo "[4/7] Deploying MySQL..."
kubectl apply -f k8s/mysql-deployment.yaml

# Deploy Jenkins
echo "[5/7] Deploying Jenkins..."
kubectl apply -f k8s/jenkins-deployment.yaml

# Deploy Nexus
echo "[6/7] Deploying Nexus..."
kubectl apply -f k8s/nexus-deployment.yaml

# Deploy Webapp
echo "[7/7] Deploying Helloworld Webapp..."
kubectl apply -f k8s/webapp-deployment.yaml

echo ""
echo "============================================"
echo "   Checking All Resources..."
echo "============================================"
echo ""
echo "--- ConfigMaps ---"
kubectl get configmaps

echo ""
echo "--- Deployments ---"
kubectl get deployments

echo ""
echo "--- Services ---"
kubectl get services

echo ""
echo "--- Pods ---"
kubectl get pods

echo ""
echo "All done! Use 'minikube service helloworld-service' to open the app."
