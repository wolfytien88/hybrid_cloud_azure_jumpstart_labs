#!/usr/bin/env bash
set -euo pipefail

# 目的：統一為資源群組底下的資源加上治理標籤。
export RG="${RG:-rg-hybrid-arc-lab}"

RESOURCE_IDS=$(az resource list --resource-group "$RG" --query "[].id" -o tsv)

for id in $RESOURCE_IDS; do
  echo "Tagging $id"
  az tag update     --resource-id "$id"     --operation Merge     --tags course="hybrid-cloud" owner="training" data-classification="internal"
done

echo "完成：已套用標籤。"
