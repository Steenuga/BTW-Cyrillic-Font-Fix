# BTW Cyrillic Font Fix

[English](#english) · [Українська](#українська) · [Release v1.0.0](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/tag/v1.0.0)

Steenuga’s client-side font addon for [Better Than Wolves Community Edition](https://github.com/BTW-Community/BTW-Public).

![Українська — Ґґ, Єє, Іі, Її. Sample rendered from the resource pack’s bitmap font.](docs/ukrainian.png)

**[BTW CE 3.1.1](https://modrinth.com/mod/btwce/version/3.1.1) · Minecraft Java 1.6.4 · Legacy Fabric**

**Download both files · Завантажте обидва файли**

| File / Файл | Folder / Папка |
| --- | --- |
| [uafontfix-1.0.0.jar](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/download/v1.0.0/uafontfix-1.0.0.jar) | `mods/` |
| [BTW_UA_Font_wide.zip](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/releases/download/v1.0.0/BTW_UA_Font_wide.zip) | `resourcepacks/` |

## English

The resource pack replaces thin Unicode Cyrillic letters with wider pixel lettering based on Monocraft. It includes Ukrainian **Ґ, Є, І, Ї** and their lowercase forms. The companion mod corrects how Minecraft measures text and restores shadows under Cyrillic letters.

### Install with Prism Launcher

1. Open your [BTW CE instance](https://wiki.btwce.com/view/Installation). Choose **Edit → Mods → Add file** and select `uafontfix-1.0.0.jar`.
2. Put `BTW_UA_Font_wide.zip` in the same instance’s `resourcepacks` folder. Keep the ZIP intact.
3. Launch the game, enable the pack in **Options → Resource Packs** and select Ukrainian or another language that uses Cyrillic.
4. Quit Minecraft completely and start it again.

The author tested both files together on BTW CE 3.1.1. Install them on the client only. The pack changes the font and leaves translations untouched. Some long labels can extend beyond buttons. Other Cyrillic languages have only been partially tested.

### Credits and license

Steenuga adapted the font and added glyphs. The font is based on [Monocraft](https://github.com/IdreesInc/Monocraft) by Idrees Hassan and is distributed under the [SIL Open Font License 1.1](resourcepack/LICENSE_Monocraft.txt). The ZIP includes the license. The mod code has no license selected yet. This is an unofficial community addon.

## Українська

Ресурспак замінює тонку кирилицю на ширший піксельний шрифт на основі Monocraft. Він містить українські **Ґ, Є, І, Ї** та їхні малі відповідники. Мод виправляє обчислення ширини тексту в Minecraft і повертає тінь під кириличними літерами.

### Встановлення через Prism Launcher

1. Виберіть [збірку BTW CE](https://wiki.btwce.com/view/Installation). Відкрийте **Edit → Mods → Add file** і виберіть `uafontfix-1.0.0.jar`.
2. Скопіюйте `BTW_UA_Font_wide.zip` до папки `resourcepacks` цієї ж збірки. Залиште архів запакованим.
3. Запустіть гру, увімкніть ресурспак у налаштуваннях і виберіть українську або іншу мову з кирилицею.
4. Повністю закрийте Minecraft і запустіть гру знову.

Автор перевірив обидва файли разом на BTW CE 3.1.1. Вони потрібні лише на клієнті. Ресурспак змінює шрифт і залишає переклад без змін. Деякі довгі написи можуть виходити за межі кнопок. Інші мови з кирилицею перевірено лише частково.

### Авторство та ліцензія

Steenuga адаптував шрифт і додав символи. В основі шрифту лежить [Monocraft](https://github.com/IdreesInc/Monocraft) від Idrees Hassan. Шрифт поширюється за [SIL Open Font License 1.1](resourcepack/LICENSE_Monocraft.txt). Текст ліцензії є в ZIP-архіві. Ліцензію для коду мода ще не обрано. Це неофіційний аддон спільноти.

---

[Mod source / Код мода](src/main/java/uafont/mixin/FontRendererMixin.java) · [Resource pack / Ресурспак](resourcepack) · [Build / Збірка](docs/build.md) · [Issues / Повідомити про помилку](https://github.com/Steenuga/BTW-Cyrillic-Font-Fix/issues)
