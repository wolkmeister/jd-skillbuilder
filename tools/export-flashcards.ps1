# export-flashcards.ps1 - merges every flashcards.csv in the repo into one Anki import file.
# Run from the repo root:
#   Set-ExecutionPolicy -Scope Process Bypass -Force; .\tools\export-flashcards.ps1
# Optional: .\tools\export-flashcards.ps1 -Folder 1l\02-contracts   (one course only)
# Output: tools\out\jd-flashcards.txt. In Anki: File > Import, pick the file, and the
# header lines set the separator and tag column for you.

param(
    [string]$Folder = ".",
    [string]$OutFile = (Join-Path $PSScriptRoot "out\jd-flashcards.txt")
)

$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$start = (Resolve-Path (Join-Path $root $Folder)).Path
New-Item -ItemType Directory -Force -Path (Split-Path $OutFile) | Out-Null

$lines = @("#separator:tab", "#html:false", "#tags column:3")
$count = 0
Get-ChildItem -Path $start -Recurse -Filter "flashcards.csv" | Where-Object { $_.FullName -notmatch "\\templates\\" } | ForEach-Object {
    $rel = $_.DirectoryName.Substring($root.Length).TrimStart('\', '/')
    $deckTag = ($rel -replace '[\\/]', '::') -replace '\s', '-'
    foreach ($row in Import-Csv -Path $_.FullName) {
        if (-not $row.front) { continue }
        $front = ($row.front -replace "`t", " ") -replace "`r?`n", " "
        $back = ($row.back -replace "`t", " ") -replace "`r?`n", " "
        $tags = (@($deckTag) + ($row.tags -split '[;\s]+' | Where-Object { $_ })) -join " "
        $lines += "$front`t$back`t$tags"
        $count++
    }
}

Set-Content -Path $OutFile -Value $lines -Encoding UTF8
Write-Host "Wrote $count cards to $OutFile" -ForegroundColor Green