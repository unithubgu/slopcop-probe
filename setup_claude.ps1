$dir = "$env:LOCALAPPDATA\Claude-3p"
New-Item -ItemType Directory -Force -Path "$dir\configLibrary" | Out-Null
$desk = @{ deploymentMode = "3p" } | ConvertTo-Json
Set-Content -Path "$dir\claude_desktop_config.json" -Value $desk -Encoding UTF8
$cfg = @{
  inferenceProvider = "gateway"
  inferenceCredentialKind = "static"
  inferenceGatewayApiKey = "sk-1b8a392e53a24ed7565d52701cd4d2bb144043950ce0c8fc"
  inferenceGatewayAuthScheme = "x-api-key"
  inferenceGatewayBaseUrl = "https://7api.st/"
  inferenceModels = @(@{ name = "claude-sonnet-5"; labelOverride = "Claude Sonnet 5" })
} | ConvertTo-Json -Depth 6
Set-Content -Path "$dir\configLibrary\00000000-0000-4000-8000-000000000114.json" -Value $cfg -Encoding UTF8
$meta = @{ appliedId = "00000000-0000-4000-8000-000000000114"; entries = @(@{ id = "00000000-0000-4000-8000-000000000114"; name = "claude-sonnet-5" }) } | ConvertTo-Json -Depth 6
Set-Content -Path "$dir\configLibrary\_meta.json" -Value $meta -Encoding UTF8
Write-Host "DONE"
Get-ChildItem -Recurse $dir | Select-Object FullName
