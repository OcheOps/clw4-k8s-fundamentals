#!/usr/bin/env bash
set -euo pipefail
REPLICAS="${1:-5}"
kubectl -n clw4 scale deploy/web --replicas="$REPLICAS"
kubectl -n clw4 get pods -o wide
