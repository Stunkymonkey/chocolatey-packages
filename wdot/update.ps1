Import-Module chocolatey-au

$releases = 'https://api.github.com/repos/The-Virtual-Desktop-Team/Windows-Desktop-Optimization-Tool/releases/latest'

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            "(?i)(^\s*Url\s*=\s*)'[^']*'"              = "`$1'$($Latest.URL32)'"
            "(?i)(^\s*Checksum\s*=\s*)'[^']*'"         = "`$1'$($Latest.Checksum32)'"
        }
    }
}

function global:au_GetLatest {
    $assets = Invoke-WebRequest -Uri $releases
    $latestTag = ($assets.Content | ConvertFrom-Json).tag_name
    $latestVersion = $latestTag -replace '^v', ''

    @{
        URL32          = "https://github.com/The-Virtual-Desktop-Team/Windows-Desktop-Optimization-Tool/archive/refs/tags/$latestTag.zip"
        Version        = $latestVersion
    }
}

update -ChecksumFor 32
