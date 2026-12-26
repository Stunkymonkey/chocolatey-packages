$ErrorActionPreference = 'Stop'

$installationDir = Join-Path "$(Get-ToolsLocation)" 'wdot'

Uninstall-BinFile -Name 'WDOT'

if (Test-Path $installationDir) {
  Remove-Item $installationDir -Recurse -Force
}
