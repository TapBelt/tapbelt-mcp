#!/usr/bin/env pwsh
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$DistDir = Join-Path $Root "dist"
$StageDir = Join-Path $DistDir "_stage"
$ZipPath = Join-Path $DistDir "tapbelt-plugin.zip"

# Validate JSON manifests before packaging
$pluginJson = Get-Content -Raw (Join-Path $Root "plugin.json") | ConvertFrom-Json
$mcpJson = Get-Content -Raw (Join-Path $Root "mcp.json") | ConvertFrom-Json
if (-not $pluginJson.name -or -not $pluginJson.version) { throw "plugin.json missing name or version" }
if (-not $mcpJson.mcpServers.tapbelt.url) { throw "mcp.json missing mcpServers.tapbelt.url" }

Remove-Item -Recurse -Force $StageDir -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path $StageDir, (Join-Path $StageDir "skills\tapbelt"), (Join-Path $StageDir "assets") | Out-Null

Copy-Item (Join-Path $Root "plugin.json") (Join-Path $StageDir "plugin.json")
Copy-Item (Join-Path $Root "mcp.json") (Join-Path $StageDir "mcp.json")
Copy-Item (Join-Path $Root "skills\tapbelt\SKILL.md") (Join-Path $StageDir "skills\tapbelt\SKILL.md")
Copy-Item (Join-Path $Root "assets\icon-light.png") (Join-Path $StageDir "assets\icon-light.png")
Copy-Item (Join-Path $Root "assets\icon-dark.png") (Join-Path $StageDir "assets\icon-dark.png")
Copy-Item (Join-Path $Root "assets\icon.svg") (Join-Path $StageDir "assets\icon.svg")

Remove-Item -Force $ZipPath -ErrorAction SilentlyContinue
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::Open($ZipPath, [System.IO.Compression.ZipArchiveMode]::Create)
try {
  Get-ChildItem -Path $StageDir -Recurse -File | ForEach-Object {
    $rel = $_.FullName.Substring($StageDir.Length + 1).Replace('\', '/')
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $rel, [System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
  }
} finally {
  $zip.Dispose()
}
Remove-Item -Recurse -Force $StageDir

$hash = (Get-FileHash -Algorithm SHA256 $ZipPath).Hash.ToLower()
$size = (Get-Item $ZipPath).Length
Write-Output "Built: $ZipPath ($size bytes, sha256:$hash)"
