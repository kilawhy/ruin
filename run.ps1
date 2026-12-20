$ErrorActionPreference = "Stop"

try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}

$manifest = "https://github.com/kilawhy/ruin-releases/releases/latest/download/release-manifest.json"
$bootstrap = "https://raw.githubusercontent.com/kilawhy/ruin-releases/main/install-and-run.ps1"
$tmp = Join-Path $env:TEMP "ruin-bootstrap.ps1"

$env:MCSCAN_MANIFEST_URL = $manifest
Invoke-WebRequest -Uri $bootstrap -OutFile $tmp -UseBasicParsing

try {
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $tmp -ManifestUrl $manifest @args
    exit $LASTEXITCODE
} finally {
    Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
}
