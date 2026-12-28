$ErrorActionPreference = 'Stop'
$parts = Get-ChildItem (Join-Path $PSScriptRoot 'payload') -Filter 'winrust-personal.patch.gz.b64.*' | Sort-Object Name
if (-not $parts) { throw 'payload parts not found' }
$b64 = -join ($parts | ForEach-Object { (Get-Content -LiteralPath $_.FullName -Raw).Trim() })
$b64 = $b64 -replace '\s', ''
$gz = [Convert]::FromBase64String($b64)
$ms = New-Object IO.MemoryStream(, $gz)
$gzs = New-Object IO.Compression.GZipStream($ms, [IO.Compression.CompressionMode]::Decompress)
$out = Join-Path $PSScriptRoot 'WinRust-personal.patch'
$fs = [IO.File]::Create($out)
try { $gzs.CopyTo($fs) } finally { $fs.Dispose(); $gzs.Dispose(); $ms.Dispose() }
$sha = (Get-FileHash -LiteralPath $out -Algorithm SHA256).Hash
if ($sha -ne '240BAF1CB8F7F92311878CEFC622B664FE2F28548DB01412DFF97E8D431F544A') { throw "SHA-256 mismatch: $sha" }
Write-Output "OK $out"
