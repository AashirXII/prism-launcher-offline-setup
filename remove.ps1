# Deletes accounts.json from Prism Launcher config folder

$targetFile = "$env:APPDATA\PrismLauncher\accounts.json"

if (Test-Path $targetFile) {
    Remove-Item -Path $targetFile -Force
    Write-Host "✅ Deleted: $targetFile" -ForegroundColor Green
} else {
    Write-Host "⚠️ File not found: $targetFile" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Next time you open Prism Launcher, it will recreate a fresh accounts.json." -ForegroundColor Cyan
