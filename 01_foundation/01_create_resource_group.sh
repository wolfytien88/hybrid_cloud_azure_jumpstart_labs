#!/usr/bin/env bash
set -euo pipefail

# 用法：
# chmod +x 01_create_resource_group.sh
# ./01_create_resource_group.sh

export SUBSCRIPTION_ID="${SUBSCRIPTION_ID:-75db8fcc-18d6-4be3-89dc-3a968020ffb5}"
export LOCATION="${LOCATION:-eastus}"
export RG="${RG:-rg-hybrid-arc-lab}"

az account set --subscription "$SUBSCRIPTION_ID"

az group create   --name "$RG"   --location "$LOCATION"   --tags course="hybrid-cloud" owner="training" environment="lab"

echo "完成：已建立資源群組 $RG，位置 $LOCATION"
