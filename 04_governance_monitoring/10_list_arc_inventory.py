"""
列出 Azure Arc-enabled servers 與 Arc-enabled Kubernetes 資源。
需要：
pip install azure-identity azure-mgmt-resource pandas
az login
"""
import os
import pandas as pd
from azure.identity import DefaultAzureCredential
from azure.mgmt.resource import ResourceManagementClient

subscription_id = os.getenv("AZURE_SUBSCRIPTION_ID")
if not subscription_id:
    raise SystemExit("請先設定環境變數 AZURE_SUBSCRIPTION_ID")

credential = DefaultAzureCredential()
client = ResourceManagementClient(credential, subscription_id)

rows = []
for r in client.resources.list():
    if r.type and (
        r.type.lower() == "microsoft.hybridcompute/machines"
        or r.type.lower() == "microsoft.kubernetes/connectedclusters"
    ):
        rows.append({
            "name": r.name,
            "type": r.type,
            "location": r.location,
            "resource_group": r.id.split("/resourceGroups/")[1].split("/")[0],
            "tags": r.tags,
        })

df = pd.DataFrame(rows)
print(df.to_string(index=False) if not df.empty else "沒有找到 Arc 資源")
df.to_csv("arc_inventory.csv", index=False, encoding="utf-8-sig")
print("已輸出 arc_inventory.csv")
