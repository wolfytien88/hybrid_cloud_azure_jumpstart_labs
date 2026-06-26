"""
混合雲事件訊息解析與根因分析範例。

預設使用規則式分析，適合課堂離線操作。
若設定 OPENAI_API_KEY，會額外呼叫模型產生較自然的事件摘要。
"""
import os
from pathlib import Path
from collections import Counter
from dotenv import load_dotenv

load_dotenv()

LOG_FILE = Path("logs_sample.txt")
REPORT_FILE = Path("root_cause_report.md")

RULES = {
    "disk": "儲存容量或磁碟 I/O 壓力",
    "cpu": "運算資源不足或尖峰工作負載",
    "timeout": "應用程式相依服務或網路延遲",
    "restarted": "容器穩定性或資源限制問題",
    "image pull": "映像檔倉庫、網路或認證問題",
    "flux": "GitOps 同步狀態",
}

def rule_based_analysis(log_text: str):
    findings = []
    lower = log_text.lower()
    for keyword, meaning in RULES.items():
        if keyword in lower:
            findings.append((keyword, meaning))
    return findings

def optional_llm_summary(log_text: str) -> str:
    api_key = os.getenv("OPENAI_API_KEY")
    model = os.getenv("OPENAI_MODEL", "gpt-4o-mini")
    if not api_key:
        return "未設定 OPENAI_API_KEY，因此本次只使用規則式分析。"

    try:
        from openai import OpenAI
        client = OpenAI(api_key=api_key)
        resp = client.chat.completions.create(
            model=model,
            messages=[
                {
                    "role": "system",
                    "content": "你是混合雲維運助教，請用繁體中文、簡潔列出可能根因、影響範圍與修復建議。"
                },
                {
                    "role": "user",
                    "content": f"請分析以下混合雲日誌：\n\n{log_text}"
                }
            ],
            temperature=0.2,
        )
        return resp.choices[0].message.content
    except Exception as e:
        return f"呼叫模型失敗，改用規則式分析。錯誤：{e}"

def main():
    log_text = LOG_FILE.read_text(encoding="utf-8")
    findings = rule_based_analysis(log_text)

    counter = Counter([meaning for _, meaning in findings])

    lines = ["# 混合雲事件根因分析報告", ""]
    lines.append("## 規則式分析結果")
    if counter:
        for meaning, count in counter.most_common():
            lines.append(f"- {meaning}：命中 {count} 次")
    else:
        lines.append("- 未命中既有規則，建議人工檢查日誌。")

    lines.append("")
    lines.append("## AI 輔助摘要")
    lines.append(optional_llm_summary(log_text))
    lines.append("")
    lines.append("## 建議處理流程")
    lines.append("1. 先確認是否為單一資源異常，或跨伺服器 / 跨叢集共同異常。")
    lines.append("2. 檢查 CPU、記憶體、磁碟、網路與錯誤率是否同時升高。")
    lines.append("3. 若為 Kubernetes，檢查 Pod restart、image pull、node pressure 與 GitOps reconciliation。")
    lines.append("4. 將修復動作轉成 Runbook，未來可透過 Azure Automation、Logic Apps 或 GitOps 自動化。")

    REPORT_FILE.write_text("\n".join(lines), encoding="utf-8")
    print(REPORT_FILE.read_text(encoding="utf-8"))

if __name__ == "__main__":
    main()
