#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:-nginx:1.27-alpine}"
kubectl -n clw4 set image deploy/web nginx="$IMAGE"
kubectl -n clw4 rollout status deploy/web
kubectl -n clw4 rollout history deploy/web
