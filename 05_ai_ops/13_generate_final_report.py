"""
將容量分析與根因分析結果整理成課堂結案報告。
"""
from pathlib import Path
from datetime import datetime

parts = []
for filename in ["capacity_recommendations.md", "root_cause_report.md"]:
    p = Path(filename)
    if p.exists():
        parts.append(p.read_text(encoding="utf-8"))
    else:
        parts.append(f"# {filename}\n尚未產生，請先執行相關分析程式。")

report = f"""# 混合雲導入與營運分析結案報告

產生時間：{datetime.now().isoformat(timespec='seconds')}

## 一、報告目的

本報告彙整混合雲資源納管、容量效能分析與事件根因分析結果，用於課堂總結與實務導入討論。

---

{chr(10).join(parts)}

---

## 四、導入建議摘要

- 先完成資源盤點與命名標準，再導入治理。
- 用 Azure Arc 統一管理地端、邊緣與多雲資源。
- 用 Azure Policy、Tag、RBAC、Update Manager 建立最低治理基線。
- 將監控資料與日誌資料集中化，讓 AI Ops 有可靠資料來源。
- 生成式 AI 適合輔助摘要、分類、建議與 Runbook 草稿，但正式修復仍需人工審核。
"""

Path("hybrid_cloud_final_report.md").write_text(report, encoding="utf-8")
print(report)
