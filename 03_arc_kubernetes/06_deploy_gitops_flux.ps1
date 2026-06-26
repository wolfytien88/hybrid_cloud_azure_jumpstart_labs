#requires -Version 5.1
$ErrorActionPreference = 'Stop'

# 目的：示範用 Azure Arc + Flux GitOps 部署 Kubernetes 應用程式。
# 請先將本 repo 推到 GitHub，或改成你自己的 Git repo URL。

if (-not $env:RG) {
    $env:RG = 'rg-hybrid-arc-lab'
}

if (-not $env:ARC_CLUSTER_NAME) {
    $env:ARC_CLUSTER_NAME = 'arc-k8s-demo'
}

if (-not $env:CONFIG_NAME) {
    $env:CONFIG_NAME = 'hello-hybrid-gitops'
}

if (-not $env:GIT_REPO_URL) {
    $env:GIT_REPO_URL = 'https://github.com/your-org/hybrid-cloud-azure-jumpstart-labs.git'
}

if (-not $env:GIT_BRANCH) {
    $env:GIT_BRANCH = 'main'
}

Write-Host "Deploying Flux GitOps configuration to Azure Arc Kubernetes cluster..."

az k8s-configuration flux create `
  --resource-group $env:RG `
  --cluster-name $env:ARC_CLUSTER_NAME `
  --cluster-type connectedClusters `
  --name $env:CONFIG_NAME `
  --scope cluster `
  --namespace flux-system `
  --kind git `
  --url $env:GIT_REPO_URL `
  --branch $env:GIT_BRANCH `
  --kustomization "name=hello-hybrid path=./manifests/hello-hybrid-app prune=true interval=5m"

Write-Host "Showing deployed configuration..."

az k8s-configuration flux show `
  --resource-group $env:RG `
  --cluster-name $env:ARC_CLUSTER_NAME `
  --cluster-type connectedClusters `
  --name $env:CONFIG_NAME `
  --output table
