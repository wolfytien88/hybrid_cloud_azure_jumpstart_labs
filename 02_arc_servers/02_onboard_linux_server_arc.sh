#!/usr/bin/env bash
set -euo pipefail

# 目的：將目前這台 Linux 主機連接到 Azure Arc。
# 注意：請在非 Azure VM、測試 VM、地端 VM 或其他雲 VM 上執行。
# 需要權限：可在指定資源群組建立 Microsoft.HybridCompute/machines 資源。

export SUBSCRIPTION_ID="${SUBSCRIPTION_ID:-75db8fcc-18d6-4be3-89dc-3a968020ffb5}"
export TENANT_ID="${TENANT_ID:-8f588aac-84ef-4cbd-8707-20982eaac202}"
export RG="${RG:-rg-hybrid-arc-lab}"
export LOCATION="${LOCATION:-eastus}"
export MACHINE_NAME="${MACHINE_NAME:-arc-linux-demo}"

az account set --subscription "$SUBSCRIPTION_ID"

echo "安裝 Azure Connected Machine Agent..."
wget https://aka.ms/azcmagent -O ~/install_linux_azcmagent.sh
bash ~/install_linux_azcmagent.sh

echo "連接到 Azure Arc..."
sudo azcmagent connect   --resource-group "$RG"   --tenant-id "$TENANT_ID"   --location "$LOCATION"   --subscription-id "$SUBSCRIPTION_ID"   --resource-name "$MACHINE_NAME"   --tags course="hybrid-cloud" environment="lab" platform="linux"

echo "檢查狀態..."
azcmagent show
az connectedmachine show --resource-group "$RG" --name "$MACHINE_NAME" --output table
