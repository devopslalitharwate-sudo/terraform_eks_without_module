#!/bin/bash

echo "Deploying Nginx LoadBalancer..."
kubectl apply -f nginx-namespace.yaml
kubectl apply -f nginx-deployment.yaml
kubectl apply -f nginx-service.yaml

echo ""
echo "Waiting for LoadBalancer IP..."
kubectl get svc -n nginx-ingress -w
