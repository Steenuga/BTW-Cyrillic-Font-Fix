#!/usr/bin/env sh
set -eu
if [ "$#" -ne 2 ]; then
  echo "Usage: sh scripts/build.sh /path/to/client-intermediary.jar /path/to/sponge-mixin.jar" >&2
  exit 2
fi
client=$1
mixin=$2
# Resolve dependency paths before changing directories.
client="$(cd "$(dirname "$client")" && pwd)/$(basename "$client")"
mixin="$(cd "$(dirname "$mixin")" && pwd)/$(basename "$mixin")"
[ -f "$client" ] && [ -f "$mixin" ] || { echo "Missing dependency JAR" >&2; exit 2; }
cd "$(dirname "$0")/.."
mkdir -p build/classes build/sources/uafont/mixin
src=src/main/java/uafont/mixin/FontRendererMixin.java
javac --release 17 -encoding UTF-8 -proc:none -classpath "$client:$mixin" -d build/classes "$src"
cp "$src" build/sources/uafont/mixin/
jar --create --no-manifest --file build/cyrillic-font-2.0.0.jar \
  -C build/classes uafont -C src/main/resources . -C build sources -C resourcepack .
jar --list --file build/cyrillic-font-2.0.0.jar
