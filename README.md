# BTW Cyrillic Font Fix

[English](#english) · [Українська](#українська) · [Download / Завантажити v2.0.0](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/tag/v2.0.0)

Steenuga’s client-side font addon for [Better Than Wolves Community Edition](https://github.com/BTW-Community/BTW-Public).

![Українська — Ґґ, Єє, Іі, Її. Sample rendered from the bitmap font.](docs/ukrainian.png)

**[BTW CE 3.1.1](https://modrinth.com/mod/btwce/version/3.1.1) · Minecraft Java 1.6.4 · Legacy Fabric · Java 17 · Client only**

## English

### v2.0.0 — All-in-One

The Monocraft-based Cyrillic pixel font and rendering fixes are now bundled in a single client-side mod. No separate resource pack is needed.

- Supports Ukrainian letters **Ґ, Є, І, Ї** and other Cyrillic text.
- Corrects glyph widths and restores text shadows.
- Does not alter game translations.
- Tested by the author with BTW CE 3.1.1. Other Cyrillic languages have only been partially tested; some long labels may extend beyond buttons.

### Installation (Prism Launcher)

1. Remove or disable the old `uafontfix-1.0.0.jar` and `BTW_UA_Font_wide.zip` if installed. Remove any older preview of the combined mod as well.
2. [Download cyrillic-font-2.0.0.jar](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/download/v2.0.0/cyrillic-font-2.0.0.jar).
3. In your BTW CE instance, select **Edit → Mods → Add file** and select the downloaded JAR. Alternatively, copy it into the instance's `mods/` folder.
4. Start Minecraft and choose your preferred language. No separate resource pack or extra restart is required.

Install only one version of the mod at a time. The [v1.0.0 release](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/tag/v1.0.0) remains available unchanged for users who prefer the original two-file installation.

### Credits and license

Steenuga adapted the font, added glyphs and created the rendering fix, with partial AI assistance. The font is based on [Monocraft](https://github.com/IdreesInc/Monocraft) by Idrees Hassan and is distributed under the [SIL Open Font License 1.1](resourcepack/LICENSE_Monocraft.txt). The license is included in the JAR. The mod code has no separate license selected yet. This is an unofficial community addon.

## Українська

### v2.0.0 — Усе в одному

Піксельний кириличний шрифт на основі Monocraft та виправлення рендерингу тепер об'єднано в одному клієнтському моді. Окремий ресурспак більше не потрібен.

- Підтримує українські літери **Ґ, Є, І, Ї** та іншу кирилицю.
- Виправляє ширину символів і повертає тінь тексту.
- Не змінює переклад гри.
- Автор перевірив збірку з BTW CE 3.1.1. Інші кириличні мови перевірено частково; деякі довгі написи можуть виходити за межі кнопок.

### Встановлення (Prism Launcher)

1. Видаліть або вимкніть старі `uafontfix-1.0.0.jar` та `BTW_UA_Font_wide.zip`, якщо вони встановлені. Також приберіть попередні тестові версії об'єднаного мода.
2. [Завантажте cyrillic-font-2.0.0.jar](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/download/v2.0.0/cyrillic-font-2.0.0.jar).
3. У збірці BTW CE відкрийте **Edit → Mods → Add file** та виберіть завантажений JAR. Або скопіюйте його в папку `mods/` збірки.
4. Запустіть Minecraft та виберіть потрібну мову. Окремий ресурспак і додатковий перезапуск не потрібні.

Встановлюйте лише одну версію мода одночасно. [Реліз v1.0.0](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/tag/v1.0.0) збережено без змін для тих, кому потрібна попередня схема з двома файлами.

### Авторство та ліцензія

Steenuga адаптував шрифт, додав символи та створив виправлення рендерингу з частковою допомогою ШІ. В основі шрифту — [Monocraft](https://github.com/IdreesInc/Monocraft) від Idrees Hassan. Шрифт поширюється за [SIL Open Font License 1.1](resourcepack/LICENSE_Monocraft.txt); текст ліцензії включено до JAR. Окрему ліцензію для коду мода ще не обрано. Це неофіційний аддон спільноти.

---

[Mod source / Код мода](src/main/java/uafont/mixin/FontRendererMixin.java) · [Font assets / Ресурси шрифту](resourcepack) · [Build / Збірка](docs/build.md) · [Issues / Повідомити про помилку](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/issues)
