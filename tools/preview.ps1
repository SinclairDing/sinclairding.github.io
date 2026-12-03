param(
    [ValidateRange(1024, 65535)][int]$Port = 4000,
    [string]$BindAddress = '127.0.0.1'
)
. "$PSScriptRoot/environment.ps1"
Push-Location $script:BlogRoot
try {
    $env:JEKYLL_ENV = 'development'
    Invoke-BlogBundle -Arguments @('exec', 'jekyll', 'serve', '--host', $BindAddress, '--port', "$Port", '--force_polling')
} finally {
    Pop-Location
}
