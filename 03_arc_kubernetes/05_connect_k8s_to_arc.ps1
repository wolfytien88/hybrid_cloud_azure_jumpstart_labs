#requires -Version 5.1
$ErrorActionPreference = "Stop"

# 目的：將既有 Kubernetes 叢集連接到 Azure Arc。
# 前提：kubectl 目前 context 已指到你要連接的叢集。

if (-not $env:SUBSCRIPTION_ID) {
    $env:SUBSCRIPTION_ID = "75db8fcc-18d6-4be3-89dc-3a968020ffb5"
}

if (-not $env:RG) {
    $env:RG = "rg-hybrid-arc-lab"
}

if (-not $env:LOCATION) {
    $env:LOCATION = "eastus"
}

if (-not $env:ARC_CLUSTER_NAME) {
    $env:ARC_CLUSTER_NAME = "arc-k8s-demo"
}

az account set --subscription $env:SUBSCRIPTION_ID

az provider register --namespace Microsoft.Kubernetes
az provider register --namespace Microsoft.KubernetesConfiguration
az provider register --namespace Microsoft.ExtendedLocation

az extension add --name connectedk8s --upgrade
az extension add --name k8s-configuration --upgrade

az connectedk8s connect `
    --name $env:ARC_CLUSTER_NAME `
    --resource-group $env:RG `
    --location $env:LOCATION `
    --tags course="hybrid-cloud" environment="lab"

az connectedk8s show `
    --name $env:ARC_CLUSTER_NAME `
    --resource-group $env:RG `
    --output table