param(
    [Parameter(Mandatory=$true)][string]$Client,
    [Parameter(Mandatory=$true)][string]$Mixin
)
$ErrorActionPreference = 'Stop'
$Client = (Resolve-Path -LiteralPath $Client).Path
$Mixin = (Resolve-Path -LiteralPath $Mixin).Path
Push-Location (Join-Path $PSScriptRoot '..')
try {
    $null = New-Item -ItemType Directory -Force -Path build/classes, build/sources/uafont/mixin
    $src = 'src/main/java/uafont/mixin/FontRendererMixin.java'
    javac --release 17 -encoding UTF-8 -proc:none -classpath "$Client;$Mixin" -d build/classes $src
    if ($LASTEXITCODE -ne 0) { throw 'Compilation failed' }
    Copy-Item -LiteralPath $src -Destination build/sources/uafont/mixin/
    jar --create --no-manifest --file build/cyrillic-font-2.0.0.jar -C build/classes uafont -C src/main/resources . -C build sources -C resourcepack .
    if ($LASTEXITCODE -ne 0) { throw 'Packaging failed' }
    jar --list --file build/cyrillic-font-2.0.0.jar
    if ($LASTEXITCODE -ne 0) { throw 'Archive validation failed' }
} finally {
    Pop-Location
}
