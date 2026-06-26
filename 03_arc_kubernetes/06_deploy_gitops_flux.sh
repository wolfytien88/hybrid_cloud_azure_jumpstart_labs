#!/usr/bin/env bash
set -euo pipefail

# 目的：示範用 Azure Arc + Flux GitOps 部署 Kubernetes 應用程式。
# 請先將本 repo 推到 GitHub，或改成你自己的 Git repo URL。
# 若只是課堂示範，可先使用 kubectl apply -k manifests/hello-hybrid-app。

export RG="${RG:-rg-hybrid-arc-lab}"
export ARC_CLUSTER_NAME="${ARC_CLUSTER_NAME:-arc-k8s-demo}"
export CONFIG_NAME="${CONFIG_NAME:-hello-hybrid-gitops}"
export GIT_REPO_URL="${GIT_REPO_URL:-https://github.com/wolfytien88/hybrid-cloud-azure-jumpstart-labs.git}"
export GIT_BRANCH="${GIT_BRANCH:-main}"

az k8s-configuration flux create   --resource-group "$RG"   --cluster-name "$ARC_CLUSTER_NAME"   --cluster-type connectedClusters   --name "$CONFIG_NAME"   --scope cluster   --namespace flux-system   --kind git   --url "$GIT_REPO_URL"   --branch "$GIT_BRANCH"   --kustomization name=hello-hybrid path=./manifests/hello-hybrid-app prune=true interval=5m

az k8s-configuration flux show   --resource-group "$RG"   --cluster-name "$ARC_CLUSTER_NAME"   --cluster-type connectedClusters   --name "$CONFIG_NAME"   --output table
