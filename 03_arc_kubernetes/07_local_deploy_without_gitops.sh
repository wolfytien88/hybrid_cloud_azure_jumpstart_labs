#!/usr/bin/env bash
set -euo pipefail

# 若課堂不想先設定 Git repo，可先用 kubectl 本機部署範例應用。
kubectl apply -k ../manifests/hello-hybrid-app
kubectl get pods,svc -n hybrid-demo
