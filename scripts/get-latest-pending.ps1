param(
    [int]$Count = 5
)

$ErrorActionPreference = "Stop"

$workspaceRoot = Split-Path -Parent $PSScriptRoot
$scanScript = Join-Path $PSScriptRoot "scan-literatures.ps1"
$indexPath = Join-Path $workspaceRoot "literatures\index.json"

& $scanScript -Quiet

$index = Get-Content -Raw -LiteralPath $indexPath | ConvertFrom-Json
$pendingStatuses = @("new_pdf", "updated_pdf", "missing_note", "stale_note")

$pending = @($index.documents | Where-Object { $pendingStatuses -contains $_.status } | Sort-Object pdfLastWriteTicksUtc -Descending | Select-Object -First $Count)

if ($pending.Count -eq 0) {
    Write-Host "No pending papers."
    exit 0
}

foreach ($item in $pending) {
    Write-Host ("{0}`t{1}`t{2}" -f $item.pdfFileName, $item.status, ($item.reasons -join ", "))
}
