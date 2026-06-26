# 混合雲部署：Azure Arc Jumpstart 實作教材程式

這份程式碼是搭配 18 小時、3 天課程使用的教學實作包。內容以 Azure Arc Jumpstart、Azure Arc、Azure Local、Arc-enabled Kubernetes、治理監控與 AI Ops 輔助分析為主。

> 注意：部分腳本會建立 Azure 資源，可能產生費用。請在實作後執行清除腳本，並先使用測試訂閱或沙盒環境。

## 建議教學環境

- Azure 訂閱
- Azure CLI
- PowerShell 7+
- Git
- kubectl
- Docker Desktop 或一個可用的 Kubernetes 叢集，例如 kind、AKS、on-prem K8s
- Python 3.10+
- 選配：Azure OpenAI 或 OpenAI API，用於 AI Ops 日誌分析

## 目錄

- `00_course/`：課程大綱與 Lab 對照表
- `01_foundation/`：環境檢查、資源群組建立
- `02_arc_servers/`：Azure Arc-enabled servers onboarding 範本
- `03_arc_kubernetes/`：Arc-enabled Kubernetes 與 GitOps 範本
- `04_governance_monitoring/`：Azure Policy、Tags、Update Manager、監控查詢
- `05_ai_ops/`：容量分析、日誌解析與根因分析範例
- `06_cleanup/`：清除資源腳本
- `manifests/`：可部署到 Kubernetes 的範例應用程式
