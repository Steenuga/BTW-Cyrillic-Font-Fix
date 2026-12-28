# BTW Cyrillic Font Fix

[English](#english) · [Українська](#українська) · [Release v1.0.0](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/tag/v1.0.0)

Steenuga’s client-side font addon for [Better Than Wolves Community Edition](https://github.com/BTW-Community/BTW-Public).

![Українська — Ґґ, Єє, Іі, Її. Sample rendered from the resource pack’s bitmap font.](docs/ukrainian.png)

**[BTW CE 3.1.1](https://modrinth.com/mod/btwce/version/3.1.1) · Minecraft Java 1.6.4 · Legacy Fabric**

**Version 2.0.0 — All-in-One Update (tested by the author; release upload pending)**

The existing [v1.0.0 release](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/tag/v1.0.0) remains available with its original two-file installation.

## English

Version 2.0.0 combines the Monocraft-based pixel Cyrillic font and rendering fixes in one client-side JAR. It includes Ukrainian **Ґ, Є, І, Ї**, corrects text width and restores Cyrillic shadows without changing translations.

### Install v2.0.0 with Prism Launcher

1. Remove the old `uafontfix-1.0.0.jar` and `BTW_UA_Font_wide.zip` if installed.
2. Open your BTW CE instance and choose **Edit → Mods → Add file**. Select the combined v2.0.0 JAR once available.
3. Launch Minecraft and select your preferred language. No separate resource pack or additional restart is required.

The author successfully tested the combined build. Some long labels may extend beyond buttons; other Cyrillic languages have only been partially tested. Client-side only.

### Credits and license

Steenuga adapted the font and added glyphs. The font is based on [Monocraft](https://github.com/IdreesInc/Monocraft) by Idrees Hassan and is distributed under the [SIL Open Font License 1.1](resourcepack/LICENSE_Monocraft.txt). The ZIP includes the license. The mod code has no license selected yet. This is an unofficial community addon.

## Українська

Версія 2.0.0 об’єднує піксельний кириличний шрифт на основі Monocraft та виправлення рендерингу в одному клієнтському JAR. Підтримує українські **Ґ, Є, І, Ї**, виправляє ширину тексту та повертає тіні, не змінюючи переклад.

### Встановлення v2.0.0 через Prism Launcher

1. Видаліть старі `uafontfix-1.0.0.jar` та `BTW_UA_Font_wide.zip`, якщо вони встановлені.
2. У збірці BTW CE відкрийте **Edit → Mods → Add file** і виберіть об’єднаний JAR версії 2.0.0 після його публікації.
3. Запустіть Minecraft та виберіть потрібну мову. Окремий ресурспак і додатковий перезапуск не потрібні.

Автор успішно протестував об’єднану збірку. Деякі довгі написи можуть виходити за межі кнопок; інші кириличні мови перевірено частково. Мод потрібен лише на клієнті. Завантаження релізу 2.0.0 ще очікується.

### Авторство та ліцензія

Steenuga адаптував шрифт і додав символи. В основі шрифту лежить [Monocraft](https://github.com/IdreesInc/Monocraft) від Idrees Hassan. Шрифт поширюється за [SIL Open Font License 1.1](resourcepack/LICENSE_Monocraft.txt). Текст ліцензії є в ZIP-архіві. Ліцензію для коду мода ще не обрано. Це неофіційний аддон спільноти.

---

[Mod source / Код мода](src/main/java/uafont/mixin/FontRendererMixin.java) · [Resource pack / Ресурспак](resourcepack) · [Build / Збірка](docs/build.md) · [Issues / Повідомити про помилку](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/issues)
