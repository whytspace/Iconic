<p align="center">
  <img src="Assets/logo.png" alt="Iconic" width="160">
</p>

# Iconic

[English](README.md) · **Deutsch**

**Icons durchsuchen statt durchscrollen – für World of Warcraft: WoW Forever, Retail und Classic.**

Das neue Ausrüstungsset steht, das Makro ist perfekt – fehlt nur noch das passende Icon. Also scrollst du durch über 33.000 Icons, bis du irgendwann entnervt das Fragezeichen nimmst.

Dabei hast du das Icon doch längst im Kopf. Warum kannst du nicht einfach nach „goldener Schild“ oder „Pfeil“ suchen? Oder nach deinem Lieblingszauber oder einem bestimmten Gegenstand?

Genau dafür gibt es **Iconic**. Es erweitert die Icon-Auswahl um Suche, Filter und Kategorien, damit du schnell genau das Icon findest, das du suchst.

*Mein neues Pala-Tank-Outfit ist endlich fertig. Jetzt fehlt nur noch ein Icon … irgendwas Lilanes.*<br>
*Vielleicht ein Schild?*<br>
*Mit etwas Gold. Aber nur ein bisschen.*

![Mit Iconic ein Icon für ein neues Ausrüstungsset finden](https://raw.githubusercontent.com/whytspace/Iconic/main/docs/images/demo.webp)

**Ein paar Sekunden später ist es gefunden.**

## Icons finden

- **Mehr Icons als in WoWs eigener Auswahl:** rund 3.000 Icons, die dort fehlen, etwa Erfolgs-, Klassen- und Handwerkswaren-Icons – für Makros, Ausrüstungssets und Banktabs.
- **Nach Motiv:** Wir haben über 30.000 Icons ausgewertet. Du kannst also nach dem suchen, was darauf zu sehen ist, zum Beispiel „Werwolf“ oder „Rose“. Auch Namen von Zaubern, Gegenständen, Reittieren, Haustieren und Währungen funktionieren – und Tippfehler verzeiht die Suche auch.
- **Nach Farbe:** Such nach Farben, die besten Treffer stehen oben. Du suchst ein Icon mit mehreren Farben, zum Beispiel Rot und Grün? Kein Problem.
- **Filter:** nach Herkunft, Klasse, Blizzard-Kategorie, Iconic-Kategorie und Beruf – oder nur deine eigenen Zauber und Gegenstände.
- **Gruppieren:** nach Herkunft, Klasse, Blizzard-Kategorie, Iconic-Kategorie, Beruf oder Farbe.
- **Vorschläge:** Icons, die zum Kontext passen, etwa die Gegenstände in einem Banktab, die Zauber in einem Makro oder die Icons deiner Spezialisierungen.
- **Zuletzt verwendet:** die Icons, die du zuletzt gewählt hast.
- **Icon-IDs** im Tooltip, immer oder nur mit gedrückter Umschalt-, Strg- oder Alt-Taste (Optionen → AddOns → Iconic).
- **Auf Deutsch:** Im deutschen Client ist die Oberfläche auf Deutsch, und du findest Icons über ihre deutschen und englischen Namen.
- Mit `/iconic` öffnest du einen eigenen Browser, um Icons nachzuschlagen und ihre IDs zu kopieren.

![Farbsuche](https://raw.githubusercontent.com/whytspace/Iconic/main/docs/images/colors.png)

## Überall verfügbar

Iconic ersetzt die Icon-Auswahl überall dort, wo das Spiel dich ein Icon wählen lässt:

- Makros
- Ausrüstungssets
- Banktabs
- Gildenbanktabs
- Transmog-Outfits

Auch in diesen Add-ons ersetzt es die eingebaute Icon-Auswahl:

- **[Bagnon](https://www.curseforge.com/wow/addons/bagnon):** Filter-Editor, Banktabs und Gildenbanktabs
- **[Baganator](https://www.curseforge.com/wow/addons/baganator):** Banktabs
- **[Clique](https://www.curseforge.com/wow/addons/clique):** eigene Makros
- **[Details!](https://www.curseforge.com/wow/addons/details), [Plater](https://www.curseforge.com/wow/addons/plater-nameplates) und [World Quest Tracker](https://www.curseforge.com/wow/addons/world-quest-tracker)** (DetailsFramework)
- Jedes weitere Add-on, das die Iconic-API nutzt

Du entwickelst selbst Add-ons? Dann bau gern Iconic ein: `Iconic.OpenPicker(onChoose, opts)` öffnet Iconic als Auswahl, und `Iconic.RegisterPicker(frame, adapter)` bindet Iconic in deine eigene Icon-Auswahl ein (siehe [`UI/API.lua`](UI/API.lua)). Alternativ kannst du einen Adapter beisteuern, so wie die in [`Adapters`](https://github.com/whytspace/Iconic/tree/main/Adapters).

![Iconic im Makrofenster](https://raw.githubusercontent.com/whytspace/Iconic/main/docs/images/picker.png)

## Installation

- **CurseForge:** [Iconic – Icon Search](https://www.curseforge.com/wow/addons/iconic-icon-search) über die CurseForge-App installieren.
- **Manuell:** `Iconic-vN.zip` aus dem [aktuellen Release](https://github.com/whytspace/Iconic/releases/latest) herunterladen und beide Ordner, `Iconic` und `Iconic_Data`, nach `World of Warcraft/_retail_/Interface/AddOns` entpacken (`_forever_` für WoW Forever, `_classic_era_`, `_anniversary_` oder `_classic_` für Classic).

## So geht's

1. Öffne das Makrofenster (`/macro`) und leg ein Makro an oder bearbeite eins. Statt der üblichen Icon-Liste erscheint Iconic.
2. Tipp einfach ins Suchfeld oder wähl Filter in der Leiste oben.
3. Mit `/iconic` stöberst du durch die Icons, ohne etwas zu ändern. `/iconic settings` öffnet die Einstellungen.

## Feedback

Fehler gefunden oder eine Idee für eine neue Funktion? Schreib's uns auf [GitHub](https://github.com/whytspace/Iconic/issues).

## Lizenz

Veröffentlicht unter der [GNU GPLv3](LICENSE). Forks müssen quelloffen bleiben und „Iconic by whytspace“ nennen.
