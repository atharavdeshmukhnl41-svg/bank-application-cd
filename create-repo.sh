#!/bin/bash

BASE_DIR=bank-application-cd

SERVICES=("auth" "user" "wallet" "gateway")
ENVS=("dev" "qa" "prod")

echo "Creating CD repository structure..."

# Root
mkdir -p $BASE_DIR
cd $BASE_DIR || exit 1

# Argo CD structure
mkdir -p argo-cd/applications/{dev,qa,prod}

# Helm charts
mkdir -p helm

for svc in "${SERVICES[@]}"; do
  mkdir -p helm/$svc/templates

  touch helm/$svc/Chart.yaml
  touch helm/$svc/values.yaml
  touch helm/$svc/templates/deployment.yaml
  touch helm/$svc/templates/service.yaml
  touch helm/$svc/templates/ingress.yaml
done

# Environment-specific values
mkdir -p environments

for env in "${ENVS[@]}"; do
  mkdir -p environments/$env

  for svc in "${SERVICES[@]}"; do
    touch environments/$env/${svc}-values.yaml
  done
done

# Namespaces
mkdir -p namespaces
touch namespaces/dev.yaml
touch namespaces/qa.yaml
touch namespaces/prod.yaml

# Argo CD application manifests
for env in "${ENVS[@]}"; do
  for svc in "${SERVICES[@]}"; do
    touch argo-cd/applications/$env/$svc.yaml
  done
done

# App of Apps
touch argo-cd/app-of-apps.yaml

# README
touch README.md

echo "CD repository structure created successfully in $BASE_DIR"

