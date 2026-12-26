$ErrorActionPreference = 'Stop'

$installationDir = Join-Path "$(Get-ToolsLocation)" 'wdot'

# Remove leftovers of previous versions
if (Test-Path $installationDir) {
  Get-ChildItem $installationDir -Directory | Remove-Item -Recurse -Force
}

$packageArgs = @{
  PackageName            = 'WDOT'
  Url                    = 'https://github.com/The-Virtual-Desktop-Team/Windows-Desktop-Optimization-Tool/archive/refs/tags/v1.1.zip'
  Checksum               = '74288bf5ae98214c95d9d45ed7f8b2c78bab2d2f731d924b91d419906e53f8ce'
  ChecksumType           = 'sha256'
  UnzipLocation          = $installationDir
}
Install-ChocolateyZipPackage @packageArgs

# The archive contains a single top-level folder named after the tag
$extractedDir = Get-ChildItem $installationDir -Directory | Select-Object -First 1

# Create "shim"
$shimArgs = @{
  PackageName    = 'WDOT'
  PSFileFullPath = Join-Path $extractedDir.FullName 'Windows_Optimization.ps1'
}
Install-ChocolateyPowershellCommand @shimArgs
