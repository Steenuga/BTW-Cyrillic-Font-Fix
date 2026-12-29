# Build / Збірка

[English](#english) · [Українська](#українська)

## English

For installation, [download the single release JAR](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/tag/v2.0.0). These instructions are for building from source.

The mod directly uses the Legacy Fabric intermediary names for Minecraft 1.6.4. The [Fabric manifest](../src/main/resources/fabric.mod.json) requires BTW CE 3.1.1 or later; the tested target is 3.1.1.

### Prerequisites

- JDK 17 (including `javac` and `jar`).
- A launched [Legacy Fabric BTW CE instance](https://wiki.btwce.com/view/Installation).
- `client-intermediary.jar` from the instance's `.fabric/remappedJars/minecraft-1.6.4-<loader version>/`.
- `sponge-mixin-<version>.jar` from Prism Launcher's `libraries/net/fabricmc/sponge-mixin/<version>/` (the source was checked with `0.17.0+mixin.0.8.7`).

Keep both dependencies outside this repository. They are compile-time dependencies, not shipped with the mod.

### Build

From the repository root, substitute your local dependency paths:

**PowerShell**

```powershell
.\scripts\build.ps1 -Client 'C:\path\to\client-intermediary.jar' -Mixin 'C:\path\to\sponge-mixin-0.17.0+mixin.0.8.7.jar'
```

**Linux / macOS**

```sh
sh scripts/build.sh /path/to/client-intermediary.jar /path/to/sponge-mixin-0.17.0+mixin.0.8.7.jar
```

The scripts compile the existing mixin and package `src/main/resources`, Java source, compiled class, and all files under `resourcepack/` into **`build/cyrillic-font-2.0.0.jar`**. The resource pack directory remains the source location for the bundled font assets; there is no separate ZIP to install. No Minecraft or Mixin dependency is bundled.

### Verify

The JAR should contain `fabric.mod.json` (version 2.0.0), `uafont.mixins.json`, `uafont/mixin/FontRendererMixin.class`, its source, `pack.mcmeta`, `assets/minecraft/textures/font/`, `assets/minecraft/font/glyph_sizes.bin` and `LICENSE_Monocraft.txt`. Build timestamps and compression settings may change archive checksums.

Install as described in the [README](../README.md). Check **Ґґ Єє Іі Її**, shadows and mixed Latin/Cyrillic spacing. Keep the old mod and resource pack disabled.

## Українська

Для встановлення [завантажте єдиний JAR релізу](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/tag/v2.0.0). Нижче наведено інструкцію для самостійної збірки.

Мод використовує intermediary-імена Legacy Fabric для Minecraft 1.6.4. [Маніфест Fabric](../src/main/resources/fabric.mod.json) вимагає BTW CE 3.1.1 або новішу; перевірена версія — 3.1.1.

### Передумови

- JDK 17 із `javac` та `jar`.
- [Збірка BTW CE на Legacy Fabric](https://wiki.btwce.com/view/Installation), яку хоча б раз запускали.
- `client-intermediary.jar` із папки `.fabric/remappedJars/minecraft-1.6.4-<версія loader>/` збірки.
- `sponge-mixin-<версія>.jar` із папки `libraries/net/fabricmc/sponge-mixin/<версія>/` у Prism Launcher (код перевірявся з `0.17.0+mixin.0.8.7`).

Зберігайте ці залежності поза репозиторієм. Вони потрібні лише для компіляції.

### Збірка

Запустіть відповідну команду з кореня репозиторію, вказавши власні шляхи до залежностей:

**PowerShell**

```powershell
.\scripts\build.ps1 -Client 'C:\path\to\client-intermediary.jar' -Mixin 'C:\path\to\sponge-mixin-0.17.0+mixin.0.8.7.jar'
```

**Linux / macOS**

```sh
sh scripts/build.sh /path/to/client-intermediary.jar /path/to/sponge-mixin-0.17.0+mixin.0.8.7.jar
```

Скрипти компілюють mixin та об'єднують ресурси мода, Java-код, скомпільований клас і всі файли з `resourcepack/` в **`build/cyrillic-font-2.0.0.jar`**. Окремого ZIP для встановлення немає. Залежності Minecraft та Mixin не додаються до JAR.

### Перевірка

Переконайтеся, що JAR містить маніфест із версією 2.0.0, конфігурацію mixin, клас і його код, `pack.mcmeta`, текстури шрифту, `glyph_sizes.bin` та `LICENSE_Monocraft.txt`. Час створення й стиснення можуть змінити контрольну суму архіву.

Встановіть мод за [README](../README.md), перевірте літери **Ґґ Єє Іі Її**, тіні та ширину змішаного латинського й кириличного тексту. Старі мод і ресурспак мають бути вимкнені.
