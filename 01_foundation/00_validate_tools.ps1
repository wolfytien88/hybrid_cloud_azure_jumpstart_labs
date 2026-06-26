# 檢查教學環境是否具備必要工具
# PowerShell 7+ 建議使用：pwsh ./00_validate_tools.ps1

$tools = @("az", "git", "kubectl", "python")

foreach ($tool in $tools) {
    $cmd = Get-Command $tool -ErrorAction SilentlyContinue
    if ($null -eq $cmd) {
        Write-Host "缺少工具：$tool" -ForegroundColor Red
    } else {
        Write-Host "已安裝：$tool -> $($cmd.Source)" -ForegroundColor Green
    }
}

Write-Host "`nAzure CLI 版本："
az version --output table

Write-Host "`n建議安裝 Azure CLI Extensions："
az extension add --name connectedmachine --upgrade
az extension add --name connectedk8s --upgrade
az extension add --name k8s-configuration --upgrade
az extension add --name monitor-control-service --upgrade
