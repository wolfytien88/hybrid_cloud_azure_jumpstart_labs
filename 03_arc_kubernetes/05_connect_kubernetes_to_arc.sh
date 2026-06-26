#!/usr/bin/env bash
set -euo pipefail

# 目的：將既有 Kubernetes 叢集連接到 Azure Arc。
# 前提：kubectl 目前 context 已指到你要連接的叢集。

export SUBSCRIPTION_ID="${SUBSCRIPTION_ID:-75db8fcc-18d6-4be3-89dc-3a968020ffb5}"
export RG="${RG:-rg-hybrid-arc-lab}"
export LOCATION="${LOCATION:-eastus}"
export ARC_CLUSTER_NAME="${ARC_CLUSTER_NAME:-arc-k8s-demo}"

az account set --subscription "$SUBSCRIPTION_ID"

az provider register --namespace Microsoft.Kubernetes
az provider register --namespace Microsoft.KubernetesConfiguration
az provider register --namespace Microsoft.ExtendedLocation

az extension add --name connectedk8s --upgrade
az extension add --name k8s-configuration --upgrade

az connectedk8s connect   --name "$ARC_CLUSTER_NAME"   --resource-group "$RG"   --location "$LOCATION"   --tags course="hybrid-cloud" environment="lab"

az connectedk8s show   --name "$ARC_CLUSTER_NAME"   --resource-group "$RG"   --output table
