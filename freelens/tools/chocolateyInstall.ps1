$ErrorActionPreference = 'Stop'

$packageArgs = @{
  PackageName            = 'freelens'
  FileType               = 'msi'
  Url64bit               = 'https://github.com/freelensapp/freelens/releases/download/v2.1.0/Freelens-2.1.0-windows-amd64.msi'
  Checksum64             = 'f054f361a6b125eedc1780140af3b4456536b1ceef4d3f8888e1ffa23d0cefdd'
  ChecksumType64         = 'sha256'
  SilentArgs             = 'ALLUSERS=1 /qn'
  ValidExitCodes         = @(0)
  SoftwareName           = 'freelens*'
}
Install-ChocolateyPackage @packageArgs
