#!/usr/bin/env bash
set -euo pipefail

# 目的：示範透過 Azure Arc Run Command 對已納管伺服器執行簡單檢查。
# 注意：Run Command 目前屬於部分情境的預覽功能，正式課程中應提醒學員以官方支援狀態為準。

export RG="${RG:-rg-hybrid-arc-lab}"
export MACHINE_NAME="${MACHINE_NAME:-arc-linux-demo}"
export RUN_COMMAND_NAME="${RUN_COMMAND_NAME:-check-disk-space}"

cat > /tmp/check-disk.sh <<'EOF'
#!/usr/bin/env bash
echo "Hostname: $(hostname)"
echo "Disk usage:"
df -h
echo "Memory:"
free -h || true
EOF

az connectedmachine run-command create   --resource-group "$RG"   --machine-name "$MACHINE_NAME"   --name "$RUN_COMMAND_NAME"   --script /tmp/check-disk.sh   --output table

echo "完成：已送出 Run Command。"
