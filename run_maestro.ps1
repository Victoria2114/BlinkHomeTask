# go to project root
Set-Location -Path $PSScriptRoot

Write-Host "Running Maestro from $PWD" -ForegroundColor Cyan

# 1) Read .env (KEY="VALUE")
$envFile = ".\.maestro\credentials.env"
if (-not (Test-Path $envFile)) {
  Write-Host ".maestro\credentials.env not found" -ForegroundColor Yellow
  exit 1
}

$kv = @{}
Get-Content $envFile | ForEach-Object {
  if ($_ -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*"(.*)"\s*$') {
    $kv[$matches[1]] = $matches[2]
    Write-Host "Loaded $($matches[1])"
  }
}

# 2) Build -e KEY=VALUE args for Maestro (this is what substitutes ${KEY})
$maestroArgs = @(
  "test", "suite.yaml",
  "-e=BLINK_EMAIL=$($kv['BLINK_EMAIL'])",
  "-e=BLINK_PASSWORD=$($kv['BLINK_PASSWORD'])"
)

# 3) Run
& maestro @maestroArgs
