param(
    [switch]$Quiet
)

$ErrorActionPreference = "Stop"

$workspaceRoot = Split-Path -Parent $PSScriptRoot
$literaturesRoot = Join-Path $workspaceRoot "literatures"
$pdfRoot = Join-Path $literaturesRoot "pdfs"
$notesRoot = Join-Path $literaturesRoot "notes"
$indexPath = Join-Path $literaturesRoot "index.json"

if (-not (Test-Path -LiteralPath $pdfRoot)) {
    throw "PDF directory not found: $pdfRoot"
}

if (-not (Test-Path -LiteralPath $notesRoot)) {
    throw "Notes directory not found: $notesRoot"
}

if (-not (Test-Path -LiteralPath $indexPath)) {
    $initialIndex = @{
        generatedAtUtc = $null
        documents = @()
    }
    $initialIndex | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $indexPath -Encoding UTF8
}

function Get-RepoRelativePath {
    param(
        [string]$RootPath,
        [string]$TargetPath
    )

    $rootUri = New-Object System.Uri((Resolve-Path -LiteralPath $RootPath).Path.TrimEnd('\') + '\')
    $targetUri = New-Object System.Uri((Resolve-Path -LiteralPath $TargetPath).Path)
    return [System.Uri]::UnescapeDataString($rootUri.MakeRelativeUri($targetUri).ToString())
}

$index = Get-Content -Raw -LiteralPath $indexPath | ConvertFrom-Json
if ($null -eq $index.documents) {
    $index = [pscustomobject]@{
        generatedAtUtc = $null
        documents = @()
    }
}

$existingByPath = @{}
foreach ($doc in @($index.documents)) {
    $existingByPath[$doc.pdfRelativePath] = $doc
}

$documents = New-Object System.Collections.Generic.List[object]
$pending = New-Object System.Collections.Generic.List[object]

$pdfFiles = Get-ChildItem -LiteralPath $pdfRoot -Filter *.pdf -File -Recurse | Sort-Object FullName

foreach ($pdf in $pdfFiles) {
    $pdfRelativePath = Get-RepoRelativePath -RootPath $workspaceRoot -TargetPath $pdf.FullName
    $stem = [System.IO.Path]::GetFileNameWithoutExtension($pdf.Name)
    $noteRelativePath = ("literatures/notes/{0}.notes.md" -f $stem)
    $notePath = Join-Path $notesRoot ("{0}.notes.md" -f $stem)
    $noteExists = Test-Path -LiteralPath $notePath
    $hash = (Get-FileHash -Algorithm SHA256 -LiteralPath $pdf.FullName).Hash
    $lastWriteTimeUtc = $pdf.LastWriteTimeUtc.ToString("o")

    $previous = $existingByPath[$pdfRelativePath]
    $isKnown = $null -ne $previous
    $hashChanged = $isKnown -and ($previous.sha256 -ne $hash)
    $noteOutdated = $false

    if ($noteExists) {
        $noteInfo = Get-Item -LiteralPath $notePath
        $noteOutdated = $noteInfo.LastWriteTimeUtc -lt $pdf.LastWriteTimeUtc
    }

    $status = "up_to_date"
    $reasons = New-Object System.Collections.Generic.List[string]

    if (-not $isKnown) {
        $status = "new_pdf"
        $reasons.Add("new_pdf") | Out-Null
    }

    if ($hashChanged) {
        $status = "updated_pdf"
        $reasons.Add("updated_pdf") | Out-Null
    }

    if (-not $noteExists) {
        if ($status -eq "up_to_date") {
            $status = "missing_note"
        }
        $reasons.Add("missing_note") | Out-Null
    } elseif ($noteOutdated) {
        if ($status -eq "up_to_date") {
            $status = "stale_note"
        }
        $reasons.Add("stale_note") | Out-Null
    }

    $document = [pscustomobject]@{
        pdfRelativePath = $pdfRelativePath
        pdfFileName = $pdf.Name
        noteRelativePath = $noteRelativePath
        sha256 = $hash
        pdfLastWriteTimeUtc = $lastWriteTimeUtc
        pdfLastWriteTicksUtc = $pdf.LastWriteTimeUtc.Ticks
        noteExists = $noteExists
        status = $status
        reasons = $reasons.ToArray()
        lastScannedAtUtc = [DateTime]::UtcNow.ToString("o")
    }

    $documents.Add($document) | Out-Null

    if ($status -ne "up_to_date") {
        $pending.Add($document) | Out-Null
    }
}

$newIndex = [pscustomobject]@{
    generatedAtUtc = [DateTime]::UtcNow.ToString("o")
    documents = @($documents.ToArray() | Sort-Object pdfLastWriteTicksUtc -Descending)
}

$newIndex | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $indexPath -Encoding UTF8

if (-not $Quiet) {
    Write-Host ("Scanned {0} PDF(s)." -f $pdfFiles.Count)
    Write-Host ("Pending review: {0}" -f $pending.Count)

    foreach ($item in @($pending.ToArray() | Sort-Object pdfLastWriteTicksUtc -Descending)) {
        Write-Host ("- {0} [{1}]" -f $item.pdfRelativePath, ($item.reasons -join ", "))
    }
}
