#!/usr/bin/env bash
set -euo pipefail
kubectl apply -k k8s/
kubectl -n clw4 rollout status deploy/web
kubectl -n clw4 get deploy,rs,pods,svc -o wide
