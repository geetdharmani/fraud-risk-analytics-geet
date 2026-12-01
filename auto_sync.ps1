Set-Location "D:\A"
while ($true) {
  $status = git status --porcelain
  if ($status) {
    git add .
    git commit -m "Auto-sync $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    git push origin main
  }
  Start-Sleep -Seconds 60
}