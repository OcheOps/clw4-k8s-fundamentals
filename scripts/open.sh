#!/usr/bin/env bash
set -euo pipefail
minikube service web-svc -n clw4 --url
