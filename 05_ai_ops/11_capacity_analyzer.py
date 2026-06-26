"""
混合雲容量與效能分析範例。

教學目的：
1. 讓學員知道監控資料不只是看圖表，也可以轉成決策建議。
2. 對應課綱中的「自動化效能分析」「智慧化調整建議」「預測性擴展」。
3. 這是離線範例，不需要連 Azure；正式環境可改讀 Azure Monitor / Log Analytics。
"""
from pathlib import Path
import pandas as pd

INPUT = Path("metrics_sample.csv")
OUTPUT = Path("capacity_recommendations.md")

def classify(row):
    risks = []
    if row["cpu_percent"] >= 85:
        risks.append("CPU 高負載")
    if row["memory_percent"] >= 80:
        risks.append("記憶體壓力")
    if row["disk_percent"] >= 85:
        risks.append("磁碟容量風險")
    if row["error_count"] >= 3:
        risks.append("錯誤事件偏高")
    return "、".join(risks) if risks else "正常"

def recommend(group):
    avg_cpu = group["cpu_percent"].mean()
    max_cpu = group["cpu_percent"].max()
    avg_mem = group["memory_percent"].mean()
    max_disk = group["disk_percent"].max()
    total_errors = group["error_count"].sum()

    recs = []
    if max_cpu >= 90 or avg_cpu >= 75:
        recs.append("建議檢查尖峰時段工作負載，必要時增加節點、調整 VM Size 或設定自動擴展。")
    if avg_mem >= 75:
        recs.append("建議檢查常駐服務、快取設定與記憶體限制，避免 OOM 或 swap 造成效能下降。")
    if max_disk >= 80:
        recs.append("建議建立容量成長趨勢圖，設定磁碟用量警示，並規劃資料生命週期管理。")
    if total_errors >= 5:
        recs.append("建議將錯誤事件送入集中式日誌平台，搭配根因分析流程處理。")
    if not recs:
        recs.append("目前未達高風險門檻，建議持續監控並保留歷史資料作趨勢分析。")
    return recs

def main():
    df = pd.read_csv(INPUT)
    df["risk"] = df.apply(classify, axis=1)

    lines = ["# 混合雲容量與效能分析報告", ""]
    for resource, group in df.groupby("resource"):
        lines.append(f"## {resource}")
        lines.append("")
        lines.append(f"- 平均 CPU：{group['cpu_percent'].mean():.1f}%")
        lines.append(f"- 最高 CPU：{group['cpu_percent'].max():.1f}%")
        lines.append(f"- 平均記憶體：{group['memory_percent'].mean():.1f}%")
        lines.append(f"- 最高磁碟用量：{group['disk_percent'].max():.1f}%")
        lines.append(f"- 錯誤總數：{int(group['error_count'].sum())}")
        lines.append("")
        lines.append("### 建議")
        for r in recommend(group):
            lines.append(f"- {r}")
        lines.append("")

    OUTPUT.write_text("\n".join(lines), encoding="utf-8")
    print(OUTPUT.read_text(encoding="utf-8"))

if __name__ == "__main__":
    main()
