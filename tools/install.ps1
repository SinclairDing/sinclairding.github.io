. "$PSScriptRoot/environment.ps1"
Push-Location $script:BlogRoot
try {
    Invoke-BlogBundle -Arguments @('install')
} finally {
    Pop-Location
}
