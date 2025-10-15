$cwd = (Get-Location).Path
Write-Host "Current folder: $cwd"
$repo = Read-Host "Repository name (example: ecocharge-site)"
if ([string]::IsNullOrWhiteSpace($repo)) { Write-Error "Repository name required"; exit 1 }
$desc = Read-Host "Description (optional)"
$privateAnswer = Read-Host "Make repo private? (y/N)"
$private = $false
if ($privateAnswer -match '^[Yy]') { $private = $true }

Write-Host "Enter your GitHub Personal Access Token (scope: repo). It will be hidden." -ForegroundColor Yellow
$tokenSecure = Read-Host "GitHub token" -AsSecureString
$ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($tokenSecure)
$token = [Runtime.InteropServices.Marshal]::PtrToStringAuto($ptr)

$body = @{ name = $repo; description = $desc; private = $private } | ConvertTo-Json

try {
  $resp = Invoke-RestMethod -Uri 'https://api.github.com/user/repos' -Method Post \
    -Headers @{ Authorization = "token $token"; 'User-Agent' = 'PowerShell' } \
    -Body $body -ErrorAction Stop
  Write-Host "Repository created: $($resp.html_url)" -ForegroundColor Green
} catch {
  Write-Error "Failed to create repo: $($_.Exception.Message)"
  exit 1
}

$remoteUrl = $resp.clone_url
Write-Host "Adding remote origin -> $remoteUrl"
git remote remove origin 2>$null
git remote add origin $remoteUrl

# Ensure branch name main
# If git branch -M not available, try fallback
git branch -M main 2>$null

Write-Host "Pushing to origin main..."
git push -u origin main

if ($LASTEXITCODE -eq 0) {
  Write-Host "Pushed successfully. Repo URL: $($resp.html_url)" -ForegroundColor Green
} else {
  Write-Error "Push failed. Check credentials or network."
}
