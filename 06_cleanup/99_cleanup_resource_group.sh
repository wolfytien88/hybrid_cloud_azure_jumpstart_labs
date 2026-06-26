#!/usr/bin/env bash
set -euo pipefail

# 注意：這會刪除整個資源群組與其中所有資源。
export RG="${RG:-rg-hybrid-arc-lab}"

read -p "確定刪除資源群組 $RG 嗎？輸入 yes 繼續：" CONFIRM
if [ "$CONFIRM" != "yes" ]; then
  echo "已取消。"
  exit 0
fi

az group delete --name "$RG" --yes --no-wait
echo "已送出刪除請求。"
