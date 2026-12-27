# Building the addon

To play, [download both release files](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/latest). The steps below are for rebuilding the mod and resource pack from source.

The mod uses the Legacy Fabric intermediary names for Minecraft 1.6.4 directly. The [Fabric manifest](../src/main/resources/fabric.mod.json) requires `btw >=3.1.1` at runtime. The release targets [BTW CE 3.1.1](https://modrinth.com/mod/btwce/version/3.1.1).

## Prerequisites

Use JDK 17 and a [Legacy Fabric instance of BTW CE](https://wiki.btwce.com/view/Installation) that has launched at least once. Locate these two compile-time dependencies locally.

- `client-intermediary.jar` is in the instance under `.fabric/remappedJars/minecraft-1.6.4-<loader version>/`.
- `sponge-mixin-<version>.jar` is under `libraries/net/fabricmc/sponge-mixin/<version>/` in Prism Launcher’s data folder. The source was checked with `0.17.0+mixin.0.8.7`.

Keep both dependency JARs outside the repository. They only go on the compiler classpath.

## PowerShell

Run these commands from the repository root, replacing the two example paths with your own.

```powershell
$client = 'C:\path\to\client-intermediary.jar'
$mixin = 'C:\path\to\sponge-mixin-0.17.0+mixin.0.8.7.jar'
$null = New-Item -ItemType Directory -Force -Path build/classes, build/sources/uafont/mixin
$src = 'src/main/java/uafont/mixin/FontRendererMixin.java'
javac --release 17 -encoding UTF-8 -proc:none -classpath "$client;$mixin" -d build/classes $src
if ($LASTEXITCODE -ne 0) { throw 'Compilation failed' }
Copy-Item -LiteralPath $src -Destination build/sources/uafont/mixin/
jar --create --no-manifest --file build/uafontfix-1.0.0.jar -C build/classes uafont -C src/main/resources . -C build sources
jar --create --no-manifest --file build/BTW_UA_Font_wide.zip -C resourcepack .
```

## Linux and macOS

Run from the repository root with the paths set for your system.

```sh
set -e
client='/path/to/client-intermediary.jar'
mixin='/path/to/sponge-mixin-0.17.0+mixin.0.8.7.jar'
mkdir -p build/classes build/sources/uafont/mixin
src=src/main/java/uafont/mixin/FontRendererMixin.java
javac --release 17 -encoding UTF-8 -proc:none -classpath "$client:$mixin" -d build/classes "$src"
cp "$src" build/sources/uafont/mixin/
jar --create --no-manifest --file build/uafontfix-1.0.0.jar -C build/classes uafont -C src/main/resources . -C build sources
jar --create --no-manifest --file build/BTW_UA_Font_wide.zip -C resourcepack .
```

## Check the results

Open the two archives in `build/`. The JAR should contain `fabric.mod.json`, `uafont.mixins.json`, the compiled mixin and its source. The ZIP should contain `pack.mcmeta`, `assets/` and `LICENSE_Monocraft.txt` at the top level. Timestamps and compression settings can change the archive checksums.

Install both files as described in the [README](../README.md). Check that the letters **Ґґ Єє Іі Її** appear with a shadow in text that normally has one. Check the spacing by mixing Latin and Cyrillic letters on a single line.
