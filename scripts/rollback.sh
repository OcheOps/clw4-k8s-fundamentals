#!/usr/bin/env bash
set -euo pipefail
kubectl -n clw4 rollout undo deploy/web
kubectl -n clw4 rollout status deploy/web
kubectl -n clw4 rollout history deploy/web
