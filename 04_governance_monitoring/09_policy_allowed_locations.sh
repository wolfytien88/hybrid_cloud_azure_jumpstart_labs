#!/usr/bin/env bash
set -euo pipefail

# 目的：示範建立一個限制 Azure 資源位置的 Policy Assignment。
# 課堂重點不是死背語法，而是理解 governance 如何套用到混合雲資源。

export SUBSCRIPTION_ID="${SUBSCRIPTION_ID:-請填入你的訂閱ID}"
export ALLOWED_LOCATION="${ALLOWED_LOCATION:-eastasia}"

POLICY_DEFINITION_ID="/providers/Microsoft.Authorization/policyDefinitions/e56962a6-4747-49cd-b67b-bf8b01975c4c"

az policy assignment create   --name "allowed-locations-lab"   --display-name "Allowed locations for hybrid cloud lab"   --scope "/subscriptions/$SUBSCRIPTION_ID"   --policy "$POLICY_DEFINITION_ID"   --params "{"listOfAllowedLocations":{"value":["$ALLOWED_LOCATION"]}}"

echo "完成：已建立 Allowed locations policy assignment。"
