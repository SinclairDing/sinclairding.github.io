$ErrorActionPreference = 'Stop'
$script:BlogRoot = Split-Path $PSScriptRoot -Parent
$portableRuby = Join-Path $script:BlogRoot '.tools/ruby/bin/ruby.exe'
if (Test-Path -LiteralPath $portableRuby) {
    $script:BlogRuby = $portableRuby
} else {
    $rubyCommand = Get-Command ruby -ErrorAction SilentlyContinue
    if (-not $rubyCommand) {
        throw 'Ruby 3.4 is required. See README.md for installation instructions.'
    }
    $script:BlogRuby = $rubyCommand.Source
}
$env:PATH = "$(Split-Path $script:BlogRuby -Parent);$env:PATH"
$rubyRoot = Split-Path (Split-Path $script:BlogRuby -Parent) -Parent
$devkitBin = Join-Path $rubyRoot 'msys64/ucrt64/bin'
if (Test-Path -LiteralPath (Join-Path $devkitBin 'libcurl-4.dll')) {
    $env:PATH = "$devkitBin;$env:PATH"
}
$env:BUNDLE_GEMFILE = Join-Path $script:BlogRoot 'Gemfile'
$env:BUNDLE_PATH = Join-Path $script:BlogRoot '.bundle/gems'
$env:BUNDLE_USER_HOME = Join-Path $script:BlogRoot '.bundle/user'
$env:GEM_SPEC_CACHE = Join-Path $script:BlogRoot '.bundle/specs'

function Invoke-BlogBundle {
    param([Parameter(Mandatory)][string[]]$Arguments)
    & $script:BlogRuby -S bundle @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Bundler command failed (exit $LASTEXITCODE)."
    }
}
