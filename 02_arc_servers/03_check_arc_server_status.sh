#!/usr/bin/env bash
set -euo pipefail

export RG="${RG:-rg-hybrid-arc-lab}"

echo "列出資源群組中的 Arc-enabled servers..."
az connectedmachine list --resource-group "$RG" --output table

echo "提示：可在 Azure Portal 搜尋 Azure Arc > Machines 檢查狀態。"
