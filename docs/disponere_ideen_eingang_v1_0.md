# Disponere — Ideen-Eingang
### Landezone für neue Ideen vor der Triage
*Version 1.0*
*Stand: 30. November 2026*

---

## Wozu dieses Dokument

Zwischen „Steffen wirft eine Idee rüber" und „die Idee steht entschieden im
Anforderungsdokument" fehlte bisher ein Platz. Ohne den landet eine Idee entweder
ungefiltert im Anforderungsdokument (und bläht es auf) oder sie geht verloren.

Dieses Dokument ist dieser Platz — die **Arbeitsfläche**. Das Anforderungsdokument
bleibt der **settled record** (nur Entschiedenes).

- **Eingang (dieses Dokument)** = roh, in Bearbeitung, wird bei jeder Triage kürzer.
- **`disponere_anforderungen`** = fertig sortiert: Versio-Features, v2-Ausblick,
  Offene Punkte.

---

## So läuft es

**1. Erfassen.** Neue Ideen kommen roh hier rein — Empfangsdatum, dein Originaltext,
unverändert. Nichts wird verworfen, nichts umgeschrieben. Ein Eingang pro Idee, immer
nach der gleichen Vorlage (unten).

**2. Triage (reiner Chat, keine Code-Session).** Ich gehe die offenen Eingänge einzeln
durch und sortiere jeden in genau einen Ausgang:

| Ausgang | wandert nach | bleibt im Eingang? |
|---|---|---|
| **→ VERSIO** | `disponere_anforderungen` (aktuelle Version, Feature/Abschnitt) | nein — entfernt |
| **→ VISIO** | `disponere_anforderungen` (v2-Ausblick) | nein — entfernt |
| **OFFEN** | `disponere_anforderungen` (Offene Punkte, mit der zu klärenden Frage) | nein — entfernt |
| **VERWORFEN** | nirgends | **ja** — bleibt unten als Gedächtnis, mit einer Zeile Begründung |

Nach der Triage sind die offenen Eingänge leer; nur „Verworfen" bleibt stehen, damit
dieselbe Idee nicht in drei Monaten neu aufschlägt.

### Status-Werte (je Eingang)

- `NEU` — reingekommen, noch nicht angeschaut.
- `ZU LESEN` — Bild/Tinte liegt vor, Transkription steht aus (siehe Bilder-Weg).
- `OFFEN` — verstanden, aber es gibt eine Gabelung zu klären.
- `→ VERSIO` / `→ VISIO` — einsortiert; gehört ins Anforderungsdokument bzw. v2-Ausblick.
- `VERWORFEN` — mit einer Zeile Begründung; bleibt als Gedächtnis.

### Bilder-Weg (Tinte / Screenshot)

Ideen können auch als handschriftliche Notiz oder Screenshot kommen.

- Das Bild kommt **in den Chat** (damit ich es lesen kann) **und** lokal nach
  `E:\disponere\docs\bilder\`.
- Dateiname: `JJJJ-MM-TT_stichwort.png` — nach Datum sortierbar, im Eingang eindeutig
  zitierbar.
- **Die Bilder werden nicht committet** (`docs/bilder/` ist per `.gitignore`
  ausgeschlossen — das Repo ist öffentlich). Sie bleiben nur auf Vega.
- Ich lege den Eingang mit dem **transkribierten Text** an, markiere „aus Bild gelesen
  am TT.MM." und verweise auf den Dateinamen. Bis zur Transkription steht er auf
  `ZU LESEN`.

---

## Eintragsvorlage

Kopiervorlage für einen neuen Eingang (Pflichtfelder oben, situative Felder unten):

```
### E-NN · <Kurzname>
- **Eingegangen:** TT.MM.JJJJ
- **Quelle:** Text aus Disponere  /  aus Bild gelesen am TT.MM. (Datei: docs/bilder/JJJJ-MM-TT_stichwort.png)
- **Kanal (deine Einordnung, falls klar):** Versio / Visio / offen
- **Original (dein Text):** <unverändert>
- **In einem Satz (meine Umformulierung):** <kurz>
- **Status:** NEU / ZU LESEN / OFFEN / → VERSIO / → VISIO / VERWORFEN
- **Größe (grob):** Doku-Zeile / halbe Session / volle Session / Architektur-Session
- **Bei OFFEN — zu klärende Frage:** <die Gabelung>
- **Bei VERWORFEN — Begründung:** <eine Zeile>
- **Nach Triage → wohin:** <Abschnitt im Anforderungsdok / v2-Ausblick / Offene Punkte>
```

`E-NN` fortlaufend nummerieren (E-01, E-02, …), damit sich ein Eingang im Chat kurz
adressieren lässt.

---

## Beispiel (bereits einsortiert — nicht mehr offen)

Zeigt die Vorlage mit echtem Inhalt und die Verzahnung mit „Offene Punkte". Dieser
Eingang ist schon abgearbeitet (in `disponere_anforderungen_v6_2.md`) und steht hier
nur als Muster.

### E-00 · Datierter Eintrag (Rezept für Freitag)
- **Eingegangen:** 13.08.2026
- **Quelle:** Text aus Disponere (im Chat gemeldet)
- **Kanal:** Versio
- **Original (dein Text):** „Rezept als Aufgabe für Freitag hinterlegen — dafür habe
  ich immer ein Bild. Das geht nicht."
- **In einem Satz (meine Umformulierung):** Ein Inhalt mit Bild, der an einem gewählten
  Tag im Journal aufsurft — ohne Abhaken, ohne die Idee der Aufgabe zu verändern.
- **Status:** → VERSIO (einsortiert)
- **Größe (grob):** volle Session (kleine Schema-Erweiterung am Eintrag)
- **Entscheidung:** datierter Eintrag mit optionalem Anzeige-Day; `Task` und
  `attachments` bleiben unangetastet.
- **Nach Triage → wohin:** Anforderungen v6.2 — Änderungsblock, Feature-Zeile, und
  Offene Punkte („Anzeige-Semantik: nur am gewählten Tag oder auch am Erstelltag?").

---

## Offene Eingänge

### E-08 · Termine thematisch taggen + Dublette bei übernommenen Terminen
- **Eingegangen:** 29.10.2026
- **Quelle:** Chat (Session 72), mit Screenshot des Journals vom 28.10.2026
- **Kanal (deine Einordnung, falls klar):** Versio
- **Original (dein Text):** „was ist mit der Möglichkeit, dass ich Termine vorher schon den #Tag
  ändern kann. Hintergrund ist, wenn ich den Termin nicht als Eintrag übernehme, stehen sie dann
  alle mit #BEW im Journal. Das ist nicht gut“
- **In einem Satz (meine Umformulierung):** Termine sollen unter ihrem Thema (Comos, eSales …)
  stehen statt unter dem Kunden-Tag des Kalenders, und ein als Eintrag übernommener Termin soll
  nicht doppelt im Journal stehen.
- **Status:** OFFEN
- **Größe (grob):** volle Session (Schema v11)
- **Stand der Diskussion:** Ersetzen statt ergänzen (ein Element erscheint unter *jedem* seiner
  Tags — `#BEW` + `#eSales` zeigte den Termin doppelt). Vorschlag **Weg B: Regeln pro Kalender**
  (Titel enthält „Comos“ → `#Comos`, sonst Kalender-Tag), greift beim Sync; Weg A (von Hand pro
  Termin) erst, wenn zu viel durchrutscht. Dublette: Eintrag merkt sich beim Übernehmen seinen
  Termin, der Termin wird ausgeblendet. Seit Session 72 ist die Vergangenheit eingefroren — die
  Grundlage dafür steht. Markierung „nicht mehr in Google“ mitnehmen.
- **Bei OFFEN — zu klärende Frage:** (1) Wie verlässlich steht das Thema im Titel — eine feste
  Handvoll Themen oder sehr gemischt? (2) Übernommenen Termin ausblenden, oder soll er (z. B.
  wegen der Uhrzeit) sichtbar bleiben?
- **Nach Triage → wohin:** Anforderungsdok, Abschnitt Google Calendar (löst „Kein
  Per-Termin-Override in v1.0“ ab), Feature-Zeile.

### E-09 · Zu einem bestimmten Tag springen
- **Eingegangen:** 29.10.2026
- **Quelle:** Chat (Session 72)
- **Kanal (deine Einordnung, falls klar):** Versio
- **Original (dein Text):** „Irgendwie müssen wir was einbauen das ich zu einem bestimmten tag
  gehen kann. Das ist jetzt etwa müßig aber nicht oberwichtig“
- **In einem Satz (meine Umformulierung):** Im Journal direkt zu einem gewählten Datum springen,
  statt zu scrollen — mit dem Nachholen ab Juni ist das Journal deutlich länger geworden.
- **Status:** NEU
- **Größe (grob):** halbe Session (Vermutung, vor Triage)
- **Nach Triage → wohin:** offen — Priorität niedrig (Steffen: „nicht oberwichtig“).

---

## Verworfen (Gedächtnis)

*— noch keiner —*

---

## Einsortiert (Kurzprotokoll)

*Knappe Zeile pro triagiertem Eingang — damit nachvollziehbar bleibt, wohin er ging.
Die ausführliche Fassung lebt im Anforderungsdokument.*

- **E-01 · Bild in der Eintragskarte klein / als Icon → VERSIO** (21.08.2026). Entschieden:
  **kleines Vorschau-Quadrat** (Motiv erkennbar, kein generisches Icon), Vollbild beim
  Antippen, gilt in Journal- und Tag-Ansicht gleich. Reine Anzeige-Änderung an der gebauten
  Bild-Ablage, kein Schema-Eingriff. → `disponere_anforderungen_v6_7.md` (Änderungsblock
  „gegenüber v6.6", Feature 1 „Teilen & Bilder", Feature-Zeile). Bild lokal auf Vega abgelegt.
- **E-02 · Tags aus der Wochenauswertung ausschließen (Feld „Nicht Auswerten") → VERSIO**
  (26.08.2026). Entschieden: Standard = alle Tags; Feld „Nicht Auswerten" nimmt Ausnahmen auf.
  Filter auf **Tag-Ebene** — ein Eintrag bleibt drin, solange er noch mindestens einen
  nicht-ausgeschlossenen Tag hat (tag-lose Einträge nie betroffen), fällt nur bei *allen* Tags
  ausgeschlossen ganz heraus. Ausschlussliste = **globale, persistente Einstellung**, bei jeder
  neuen Woche im Feld vorbefüllt und beim Ändern zurückgeschrieben. Kein Schema-Zwang; Ablage
  der Liste reversibel. → `disponere_anforderungen_v6_9.md` (Änderungsblock „gegenüber v6.8",
  Kernkonzept 8, Feature-Zeile). Größe: halbe Session. **Gebaut in Session 64 (9.9.2026, feat `f9397fb`); Weg B: Filter über Einträge, Aufgaben und Termine, ausgeschlossene Tags auch aus Suffixen und Tag-Übersicht.**
- **E-03 · Tags im Brücken-Sheet editierbar → VERSIO** (29.08.2026). Entschieden: geerbte Tags im
  gemeinsamen `bridge_sheet` editierbar (hinzufügen/entfernen/ändern) über alle drei Brücken-Beine,
  mit Kanonisierung; beim read-only-Termin kein Rückschreiben auf die Quelle. →
  `disponere_anforderungen_v6_13.md`. Größe: halbe Session. **Gebaut in Session 61 (feat `d031935`).**
- **E-04 · OneCalendar im Teilen-Menü (`text/calendar` / `.ics`)** — direkt in Warteschlange und
  Anforderungen erfasst, lief nicht über den Eingang; hier nur als Pointer, damit die Nummerierung
  nachvollziehbar bleibt. **Gebaut in Session 69 (27.09.2026, feat `4c475b3`); `ics_import.dart`,
  Stream-Lesepfad in `MainActivity`. OneCalendar teilt als `text/calendar`-Datei.** →
  `disponere_anforderungen_v6_20.md`.
- **E-06 · Text überall markier- und kopierbar → VERSIO** (24.09.2026). Gemeldet im Chat mit
  Screenshot der Tag-Ansicht (#Comos); Behelf bisher: Eintrag → Aufgabe → Eintrag, aufwendig und
  verfälschend. Entschieden: **Ausschnitt markieren**, **überall** wo gespeicherter Text steht
  (ohne Strichbilder/Bilder), **Weg 2**: lange drücken wird einheitlich zur Markier-Geste, die
  bisherigen Long-Press-Menüs wandern hinter ein ⋮-Symbol an der Karte. Kein Schema. →
  `disponere_anforderungen_v6_17.md` (Änderungsblock „gegenüber v6.16", Abschnitt „Text markieren
  & kopieren", Feature-Zeile). Größe: halbe bis ganze Session. Als nächste Session vor E-05.
  **Gebaut in Session 67 (24.09.2026, feat `0ac7dab`); `SelectionArea` je Screen, ⋮-Widget
  `card_menu_button.dart`, auch an der Aufgabenübersicht (vierte Long-Press-Belegung).**
- **E-05 · Autosave / Entwurf sichern in den Compose-Sheets → VERSIO** (15.09.2026, triagiert
  24.09.2026). Ungespeicherter Tipptext ging verloren, wenn Android die App im Hintergrund beendete
  oder das Sheet zuging. Entschieden: Entwurf in `shared_preferences`, **zwei Slots** („Neuer
  Eintrag“; Termin → Eintrag, an den Termin gebunden), **Wiederherstellung mit Hinweis** und
  „Verwerfen“, **Wegwischen behält** den Entwurf, gesichert werden Text und Tags; Bearbeiten und
  Teilen außen vor; kein Berührungspunkt mit N5. → `disponere_anforderungen_v6_19.md`
  (Änderungsblock „gegenüber v6.18“, Abschnitt „Entwurf sichern“, Feature-Zeile).
  **Gebaut in Session 68 (24.09.2026, feat `5783e20`); `draft_store.dart`, `draft_hint.dart`.**
- **E-07 · Wochenauswertung am Montag der Folgewoche → VERSIO** (13.10.2026). Gemeldet im Chat
  nach dem Test der neu gegliederten Auswertung (Session 70). Entschieden: Die übernommene
  Auswertung steht **immer am Montag der Folgewoche**, egal ob am Freitag nach 12:00 oder später
  in der Folgewoche erstellt — sie ist der Start in die neue Woche. Heute landet sie am
  Erstelltag. Naheliegender Weg: vorhandener Anzeige-Tag (`display_day`); kein Schema-Eingriff
  erwartet. → `disponere_anforderungen_v6_21.md` (Änderungsblock „gegenüber v6.20“,
  Kernkonzept 8, Feature-Zeile). Größe: kleine Session.
  **Gebaut in Session 71 (29.10.2026, feat `d557619`)** — Zieltag streng (auch ein vergangener
  Montag), `#Wochenauswertung` fest ausgeschlossen. → `disponere_anforderungen_v6_22.md`.
- **E-10 · Überfällige Aufgaben oben im Journal rot → VERSIO** (30.11.2026, per „Frag Lucy“).
  Original: „abgelaufene Task müssen in der Taskleiste im Journal oben mit rotem Kästchen oder
  so angezeigt werden.“ Entschieden: im Heute-fällig-Block, zuerst, rotes Kästchen + „seit
  TT.MM.“; hebt v6.1 („überfällig nur im Panel“) auf. Direkt gebaut, ohne Triage-Umweg.
  **Gebaut in Session 73 (30.11.2026, feat `fb0854c`).** → `disponere_anforderungen_v6_24.md`.
- **E-11 · Termin → Eintrag aufbereiten → VERSIO** (30.11.2026, per „Frag Lucy“). Original:
  „wenn Termine übernommen werden muss der Text aufgearbeitet werden – kurze Stichpunkte,
  Auflistung der Teilnehmer, wenn Vortermine erkenntlich sind nach Datum auflisten“.
  Entschieden: Claude **automatisch**, für alle Kalender; Vortermine nur aus dem Termintext;
  Original einklappbar; Teilnehmer live von Google; Cache pro Termin. Kein Schema.
  **Gebaut in Session 73 (30.11.2026, feat `fb0854c`).** → `disponere_anforderungen_v6_24.md`.

---

*Eingang = Arbeitsfläche · Anforderungsdokument = settled record.*
