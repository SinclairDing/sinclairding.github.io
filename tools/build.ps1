param(
    [string]$Url = '',
    [string]$BaseUrl = '',
    [string]$Destination = '_site'
)
. "$PSScriptRoot/environment.ps1"
if ($BaseUrl -and -not $BaseUrl.StartsWith('/')) {
    throw 'BaseUrl must be empty or start with /, for example /my-blog.'
}
Push-Location $script:BlogRoot
try {
    $env:JEKYLL_ENV = 'production'
    $cacheDirectory = Join-Path $script:BlogRoot '.jekyll-cache'
    New-Item -ItemType Directory -Force -Path $cacheDirectory | Out-Null
    $overrides = @{}
    if ($PSBoundParameters.ContainsKey('BaseUrl')) {
        $overrides.baseurl = $BaseUrl.TrimEnd('/')
    }
    if ($Url) { $overrides.url = $Url.TrimEnd('/') }
    $overrides | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $cacheDirectory 'build-config.yml') -Encoding utf8
    Invoke-BlogBundle -Arguments @('exec', 'jekyll', 'build', '--config', '_config.yml,.jekyll-cache/build-config.yml', '--destination', $Destination)
} finally {
    Pop-Location
}
