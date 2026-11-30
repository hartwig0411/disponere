# Disponere
### Strukturiertes Denken und Notieren
*Anforderungsdokument — Version 6.24*
*Stand: 30. November 2026 (E-10 überfällige Aufgaben rot im Heute-Block, E-11 Termin → Eintrag automatisch aufbereitet; Session 73, feat `fb0854c`)*

---

## Was sich gegenüber Version 6.23 geändert hat

Umsetzung am 30. November 2026 (Session 73) — **zwei dringende Alltagswünsche, direkt entschieden
und gebaut.** Am MatePad bestätigt („Das sieht alles gut aus und funktioniert“), feat `fb0854c`.
Kein Schema-Eingriff.

**E-10 — Überfällige Aufgaben fallen oben im Journal auf.** Die Entscheidung aus v6.1 („offen,
überfällig → nur im Heute-Panel“) ist aufgehoben:
1. Der Aufgaben-Block oben im heutigen Journal zeigt **heute fällige und überfällige** offene
   Aufgaben. Überfällige stehen **zuerst** (älteste oben), mit **rotem Kästchen** und rotem
   „seit TT.MM.“ vor dem Text.
2. Aufgaben ohne Datum bleiben wie bisher nur im Heute-Panel.
3. Die Überschrift heißt weiter „HEUTE FÄLLIG“. *(umkehrbar, siehe Offene Punkte)*

**E-11 — Termin → Eintrag wird aufbereitet.**
1. **Automatisch durch Claude** beim Öffnen von „Zu Eintrag machen“, für **alle Kalender**
   (Steffen, nach dem Hinweis, dass damit auch Arbeitstermine mit Kundeninhalten an die API
   gehen). Das Sheet öffnet sofort mit dem Original; neben „TERMIN“ steht der Status.
2. **Ergebnis:** Rubriken *Stichpunkte* (höchstens 8, kurz), *Teilnehmer*, *Vortermine*
   (TT.MM.JJJJ, aufsteigend). Eine Rubrik ohne Inhalt entfällt. Nichts erfinden; Einwahldaten,
   Kennwörter und Signaturen fallen weg.
3. **Teilnehmer** werden live bei Google abgefragt (Räume und man selbst nicht, Organisator
   markiert). Ohne Netz oder Anmeldung sucht Claude sie im Text. *(umkehrbar: kein Cache-Feld)*
4. **Vortermine** nur aus dem Termintext (weitergeleitete Mails, Protokolle), nicht aus dem
   Kalender.
5. **Original bleibt:** gespeichert hinter einer Trennzeile „──── Original ────“ im
   Import-Text, in der Eintragskarte hinter „Original anzeigen“ eingeklappt. Die Suche findet
   weiter Wörter aus dem Original.
6. Hat Steffen das Import-Feld schon geändert, überschreibt die Aufbereitung nichts. Scheitert
   sie, bleibt das Original („nicht aufbereitet“).
7. Das Ergebnis wird **pro Termin** zwischengespeichert (`shared_preferences`); erneutes Öffnen
   kostet keinen zweiten Aufruf. *(umkehrbar: kein Ablauf)*

**Leitsatz Claude-Integration ergänzt:** E-11 ist der erste Aufruf ohne eigenen Knopf. Ursache
bleibt eine Handlung („Zu Eintrag machen“), das Ergebnis ist vor dem Speichern sichtbar und
editierbar — der Grundsatz „nichts landet ungesehen im Journal“ gilt weiter.

---

## Was sich gegenüber Version 6.22 geändert hat

Umsetzung am 29. Oktober 2026 (Session 72) — **Kalender-Vergangenheit eingefroren.** Am MatePad
bestätigt („Hat funktioniert“), feat `93ea520`. Kein Schema-Eingriff.

**Befund:** Der Sync löschte bei jedem Abgleich alle Termine eines Kalenders und schrieb nur das
rollende Fenster (−30/+365 Tage) neu. Dadurch schrieben Änderungen in Google vergangene Tage im
Journal rückwirkend um, und **Termine älter als 30 Tage verschwanden ganz** — eine Nebenwirkung,
keine Entscheidung. Ein deaktivierter Kalender war auch in der Vergangenheit unsichtbar, ein aus
Google verschwundener nahm seine komplette Historie mit.

**Entschieden:**
1. **Die Vergangenheit ist Journal, der Kalender ist Live-Spiegel.** Ein Termin bleibt bis
   **3 Tage** nach seinem Endtag live (Karenz für Korrekturen vom Folgetag), danach ist er
   eingefroren: Änderungen und Absagen aus Google erreichen ihn nicht mehr, und er fällt nicht
   mehr aus dem Abruffenster.
2. **Hinzugefügt ja, umgeschrieben nein:** Ein in Google nachgetragener Termin für einen
   eingefrorenen Tag kommt noch an. Wird ein eingefrorener Termin in die Zukunft verschoben,
   zieht er um. *(umkehrbar)*
3. **Kalender deaktivieren:** Heutige und künftige Termine fliegen raus, die Vergangenheit bleibt
   sichtbar. Ein mehrtägiger Termin, der bis heute reicht, geht dabei ganz. *(umkehrbar)*
4. **Kalender verschwindet aus Google** (z. B. abbestellt): wie Deaktivieren. Mit verbliebener
   Historie bleibt er als deaktivierte Quelle in den Einstellungen stehen. Eine saubere
   Markierung „nicht mehr in Google“ kommt mit der nächsten Schema-Änderung (→ Offene Punkte).
5. **Tags folgen der Kalender-Zuordnung auch rückwirkend** (Zuordnung ändern, Tag umbenennen):
   Eingefroren sind die Google-Daten (Titel, Zeit, Existenz), die Tags gehören Disponere.
   *(umkehrbar)*
6. **„Vergangenheit nachholen“:** Knopf in den Kalender-Einstellungen, ruft einmalig ab
   **01.06.2026** ab (Beginn der Alltagsnutzung) und holt die verlorenen Termine zurück —
   derselbe Abgleich mit größerem Fenster, eingefrorene Termine bleiben unberührt.

**Neu im Eingang:** E-08 (Termine thematisch taggen statt Kunden-Tag `#BEW`; Dublette bei
übernommenen Terminen) und E-09 (zu einem bestimmten Tag springen). **Doku-Korrektur:** Ink-Modus
Weg A ist seit Session 63 gebaut; offen bleibt nur die Kachelung langer Rollen für die Auswertung.

---

## Was sich gegenüber Version 6.21 geändert hat

Umsetzung am 29. Oktober 2026 (Session 71) — **E-07 gebaut: die Wochenauswertung steht am Montag
der Folgewoche.** Am MatePad bestätigt („sieht gut aus, passt so“), feat `d557619`. Kein
Schema-Eingriff — der Weg führt über den vorhandenen Anzeige-Tag (`display_day`).

**Entschieden:**
1. **Zieltag streng:** Die übernommene Auswertung steht **immer am Montag nach der ausgewerteten
   Woche**. Ab Freitag 12:00 erstellt, liegt dieser Montag in der Zukunft — der Eintrag wartet
   still bis dahin. Unter der Woche (Vorwoche) oder zurückgeblättert liegt er schon zurück — der
   Eintrag steht dann unter diesem vergangenen Montag. Ist der Zieltag heute, wird es ein
   gewöhnlicher Eintrag ohne Datiert-Marker.
2. **Hinweis nach dem Übernehmen,** wenn der Zieltag nicht heute ist („Wochenauswertung steht am
   Montag, … im Journal“) — sonst sähe es aus, als wäre nichts gespeichert.
3. **`#Wochenauswertung` fest ausgeschlossen:** Mit E-07 liegt jede Auswertung im Fenster der
   nächsten. Ein Eintrag, eine Aufgabe oder ein Termin mit diesem Tag fällt **immer** aus dem
   Material — auch wenn weitere Tags dazugekommen sind. Der Eintrag im Feld „Nicht Auswerten“ ist
   damit überflüssig; der Hinweistext darunter nennt den festen Ausschluss.

Offener Punkt „`#Wochenauswertung` fest ausschließen“ damit erledigt.

---

## Was sich gegenüber Version 6.20 geändert hat

Umsetzung am 13. Oktober 2026 (Session 70) — **Wochenauswertung kürzer, knapper, ohne Deutung.**
Aus dem Tagesbetrieb: Die Auswertung war zu lang und zu schwammig. Am Beispiel KW 40 gezeigt: Die
Comos-Checkliste stand vier Mal da (Überblick, Vorangekommen, Beobachtungen, Aufgaben), die
Vorschläge wiederholten die offenen Aufgaben, und „Beobachtungen“ lieferte Deutungen statt Inhalt
(„dominierendes Thema“, „dichtester Tag“, „Wochenende ohne Einträge“). Am MatePad bestätigt
(„sehr viel besser“), feat `87f99b1`.

**Entschieden:**
1. **Gliederung nach Tag statt nach Abschnitt.** Ein Block pro Tag (häufigster zuerst) mit
   höchstens drei Zeilen: Stand · Erledigt · Offen. Mehr als drei erledigte Aufgaben werden mit
   Anzahl zusammengefasst, offene stehen einzeln (mit „wartet auf …“ in Klammern, wenn das im
   Material steht). Nicht Getaggtes kommt in einen Block „Ohne Tag“; am Ende nur Termine und
   Fristen, die ausdrücklich mit Datum im Material stehen.
2. **Gestrichen:** Überblick, Beobachtungen, Vorschläge, die eigene Aufgabenliste, Aussagen über
   die Woche als Ganzes. Jede Information steht genau einmal.
3. **Kein Abschluss-Kommentar:** Ein Thema ohne erledigte Aufgabe gilt als offen und wird nicht
   kommentiert. Ein eigenes „Thema erledigt“-Signal in der App bleibt zurückgestellt — erst wenn
   die Auswertung ohne es nicht trägt.
4. **Thinking aus** für die Wochenauswertung (wie bei der Tinte). Mit dem strengeren Prompt hatte
   das Nachdenken bei einer vollen Woche das Token-Budget aufgebraucht, bevor Text kam. Eine leere
   Antwort nennt jetzt den Abbruchgrund.

**Bedienhinweis:** `#Wochenauswertung` gehört in „Nicht Auswerten“ — sonst wird die Auswertung der
Vorwoche in der nächsten Woche mit ausgewertet. Ob das fest in den Code soll, ist offen.

**Neu entschieden, noch nicht gebaut (E-07):** Die übernommene Auswertung steht **immer am Montag
der Folgewoche** — egal ob am Freitag nach 12:00 oder später in der Folgewoche erstellt. Heute legt
der Code sie am Erstelltag an.

**Warteschlange:** Die **Fable-5-Zweitmeinung entfällt** (Steffen, 13.10.2026). Die beiden
vorliegenden Reviews (Sessions 49 und 50) genügen.

Kein Schema-Eingriff.

---

## Was sich gegenüber Version 6.19 geändert hat

Umsetzung am 27. September 2026 (Session 69) — **Kalendertermine lassen sich an Disponere teilen
(E-04).** Aus dem Tagesbetrieb: Beim Teilen eines Termins aus **OneCalendar** tauchte Disponere im
Teilen-Dialog nicht auf. Am MatePad bestätigt, feat `4c475b3`.

**Befund:** Nicht nur das Manifest fehlte. Der native Empfang las Text ausschließlich aus
`EXTRA_TEXT`; ein Termin kommt aber als **Datei** (`EXTRA_STREAM`). Per Log bestätigt:
OneCalendar teilt als `text/calendar`-Datei über den eigenen FileProvider.

**Entschieden (alle umkehrbar):**
1. **Breit registrieren:** `text/calendar`, `text/x-vcalendar`, `application/ics`; gelesen wird
   die Datei, ersatzweise der Text. Bewusst **nicht** `application/octet-stream` — sonst stünde
   Disponere bei jeder beliebigen Datei im Teilen-Dialog.
2. **Eigener kleiner ICS-Leser, kein Paket** (Verlässlichkeit vor Bastelei). Aus dem Termin wird
   lesbarer Text: Titel, Datum und Uhrzeit, Ort, „(Serientermin)“ bei Wiederholung, dann die
   Beschreibung mit verdichteten Leerzeilen. Lässt sich nichts lesen, kommt der Rohtext.
3. **Normales Teilen-Landeblatt, heutiges Datum:** Termintext im grauen Import-Feld, Notizfeld frei
   für eigene Gedanken. Nicht die Brücke Termin → Eintrag — die gehört zu Google-Kalender-Terminen.

**Nebenbei behoben:** Geteilter Text landete beim **Kaltstart** (App war zu) im Notizfeld statt im
Import-Feld; jetzt verhalten sich beide Wege gleich.

**Umkehrbare Details (markiert):** Zeitzonen werden nicht umgerechnet — mitteleuropäische Termine
zeigen die Uhrzeit wie eingetragen, eine fremde Zeitzone steht in Klammern dahinter; UTC-Zeiten
werden korrekt in Gerätezeit umgerechnet. Jeder eingehende Share wird zur Diagnose protokolliert
(nur Typ und Metadaten, keine Inhalte). Kein Schema-Eingriff.

Keine offenen E-Eingänge mehr. Nächstes Warteschlangen-Element: aus N2, N4, N5, T1–T3, F4–F6 zu
wählen; Fable-5-Zweitmeinung bewusst zuletzt vor v1.0.

---

## Was sich gegenüber Version 6.18 geändert hat

Triage und Umsetzung am 24. September 2026 (Session 68) — **Ungespeicherter Tipptext geht nicht
mehr verloren (E-05).** Aus dem Tagesbetrieb: Text im „Neuer Eintrag“-Sheet oder in der Brücke
Termin → Eintrag war weg, nachdem das Tablet kurz beiseitegelegt oder im Meeting diskutiert wurde.
Am MatePad bestätigt, feat `5783e20`.

**Entschieden (alle umkehrbar):**
1. **Wiederherstellung mit Hinweis**, nicht still: „Entwurf von 14:32 wiederhergestellt ·
   Verwerfen“. Die Sheets haben keinen Abbrechen-Knopf — „Verwerfen“ ist der bewusste Weg, einen
   alten Entwurf loszuwerden.
2. **Ablage in `shared_preferences`, zwei Slots** (kein Schema-Eingriff): einer für „Neuer
   Eintrag“, einer für Termin → Eintrag. Der Brücken-Entwurf gehört zu genau einem Termin (Kalender
   + Termin + Tag) und kommt nur dort zurück.
3. **Keine Berührung mit der Start-Reihenfolge (N5):** Der Entwurf wird erst beim Öffnen eines
   Sheets gelesen.
4. **Wegwischen behält den Entwurf.** Gelöscht wird er nur durch Speichern oder „Verwerfen“. So ist
   es gleich, ob Android die App beendet oder das Sheet versehentlich zugewischt wurde.
5. **Gesichert werden eigener Text und Tags** — nicht Bild, Anzeige-Tag oder der Termintext (der
   entsteht aus dem Termin neu). **Nicht betroffen:** „Eintrag bearbeiten“ und das
   Teilen-Landeblatt.

**Mechanik:** laufend entprellt sichern, beim Wechsel in den Hintergrund sofort; beim Öffnen
vorbelegen. **Umkehrbares Detail (markiert):** Wer im „Neuer Eintrag“-Sheet zuerst tippt und dann
den Stift-Knopf nimmt, findet den getippten Text beim nächsten „Neuer Eintrag“ als Entwurf wieder
(bisher ging er verloren).

Nächstes Warteschlangen-Element: **E-04** (OneCalendar im Teilen-Menü).

---

## Was sich gegenüber Version 6.17 geändert hat

Umsetzung am 24. September 2026 (Session 67) — **Text aus Disponere ist überall markier- und
kopierbar (E-06), wie in v6.17 entschieden (Weg 2).** Am MatePad bestätigt, feat `0ac7dab`.

**Markieren:** Eine bildschirmweite Auswahl (`SelectionArea`) liegt über Journal (Einträge,
Tagesinfo, Aufgaben- und Termintexte), Heute-Panel, Tag-Ansicht, Suchergebnissen und
Aufgabenübersicht; die Wochenauswertung war bereits markierbar. Lange drücken markiert,
Auswahlgriffe erweitern — auch über Kartengrenzen hinweg —, dann Kopieren. Tinte und Bilder
bleiben außen vor.

**⋮ statt langem Drücken:** Ein gemeinsames, dezentes ⋮-Symbol (`card_menu_button.dart`) an
Eintrags-, Aufgaben- und Terminkarten sowie an den offenen Aufgaben der Aufgabenübersicht öffnet
die bisherigen Aktionen inhaltlich unverändert: Aktionsblatt am Eintrag (Teilen / Löschen / Aufgabe
daraus), Brücke „Als Eintrag vormerken“ an der Aufgabe (direkt, ohne Zwischenmenü — wie vorher),
„Zu Eintrag machen“ am Termin. Beim Einsammeln fand sich eine vierte, bisher nicht dokumentierte
Long-Press-Belegung (Aufgabenübersicht) — auch sie liegt jetzt hinter dem ⋮. Das ⋮ erscheint nur,
wo vorher lange drücken etwas bewirkte (nicht an vergangenen oder erledigten Aufgaben).

**Umkehrbare Details (markiert):** Leer-Einladung und Sortier-Schalter sind nicht markierbar (kein
gespeicherter Text). Eintragskarten laufen jetzt immer über die volle Breite, damit das ⋮ am rechten
Rand sitzt — in den Tag-Clustern vergangener Tage waren sie bisher nur inhaltsbreit. Kein
Schema-Eingriff.

Nächstes Warteschlangen-Element: **E-05** (Autosave, Triage der offenen Fragen), danach **E-04**.

---

## Was sich gegenüber Version 6.16 geändert hat

Triage am 24. September 2026 (Chat, keine Code-Session) — **Text aus Disponere wird überall
markier- und kopierbar (E-06).** Aus dem Tagesbetrieb: Gespeicherter Text lässt sich an keiner
Stelle kopieren. Der bisherige Behelf — aus dem Eintrag eine Aufgabe machen und daraus wieder einen
Eintrag — ist aufwendig und verfälscht Zeitstempel und Verknüpfungen.

**Entschieden: Ausschnitt markieren (nicht „ganzen Eintrag kopieren“).** Standard-Android-Auswahl:
lange drücken → Auswahlgriffe → Kopieren. Gebraucht werden Ausschnitte (z. B. eine einzelne Zeile
in einen Antrag übernehmen), nicht der ganze Eintrag.

**Entschieden: überall, wo gespeicherter Text angezeigt wird.** Journal (Einträge, Tagesinfo,
Aufgaben- und Termintexte im Tagesblock, Heute-Panel), Tag-Ansicht, Suchergebnisse,
Aufgabenliste, Wochenauswertung. Ausgenommen sind Strichbilder (Tinte) und Bilder — dort gibt es
keinen Text; angezeigter erkannter Text ist dagegen markierbar.

**Entschieden: Weg 2 — lange drücken markiert, die Aktionsmenüs wandern hinter ⋮.** Lange drücken
war dreifach belegt (Aktionsblatt am Eintrag; Brücke auf der Aufgabenkarte; Brücke auf der
Terminkarte). Weil „überall markieren“ und „lange drücken öffnet ein Menü“ auf derselben Karte
nicht zusammengehen, wird lange drücken **einheitlich zur Markier-Geste**. Die bisherigen Menüs
bleiben inhaltlich unverändert und öffnen sich künftig über ein kleines **⋮-Symbol** an der
jeweiligen Karte. Verworfen wurde Weg 1 („Text markieren“ als Menüpunkt mit eigener Leseansicht):
schonender für Gebautes, aber ein Schritt mehr bei jedem Kopieren — und schnelles, fließendes
Kopieren ist der Zweck.

**Bleibt wie es ist:** Antippen einer Karte (Eintrag → Bearbeiten-Sheet), Antippen des
Vorschau-Quadrats (→ Vollbild), Abhaken von Aufgaben. Kein Schema-Eingriff.

**Umkehrbare Detailentscheidungen für die Coding-Session** (markiert): (1) Markieren
bildschirmweit per `SelectionArea` statt einzelner `SelectableText`-Felder — erlaubt auch eine
Auswahl über mehrere Karten hinweg; Rückfall auf `SelectableText` pro Karte, falls sich
`SelectionArea` mit Tipp-Gesten oder dem Stift nicht sauber verträgt. (2) Position und Größe des
⋮-Symbols (dezent, rechts oben an der Karte). (3) Ob in der Wochenauswertung schon ein
`SelectableText` liegt — vor dem Bauen im Code prüfen.

**Vor dem Bauen im Code prüfen:** alle bestehenden `onLongPress`-Belegungen einsammeln (auch
solche, die hier nicht dokumentiert sind), damit keine Aktion beim Umzug hinter ⋮ verloren geht.

Größe: halbe bis ganze Session (viele Anzeige-Stellen, aber jeweils kleine Eingriffe).
**Reihenfolge:** E-06 als nächste kurze Session, nicht mit E-05 (Autosave) gebündelt; danach E-05
und E-04.

---

## Was sich gegenüber Version 6.15 geändert hat

Umsetzung am 9. September 2026 (Session 64) — **das Feld „Nicht Auswerten" schließt Tags global aus
der Wochenauswertung aus (E-02).** Aus dem Ideen-Eingang (entschieden 26.08.): Manche Tags — etwa
`#Privat` — sollen nicht in die von Claude gelesene Woche einfließen, ohne dass man die Einträge
löscht oder umtaggt.

**Filter auf Tag-Ebene, konsistent über alles Getaggte (Weg B).** Standardmäßig fließen weiterhin
**alle** Tags ein. Das neue Feld nimmt die auszunehmenden Tags auf; ein **Eintrag, eine Aufgabe oder
ein Termin** bleibt im Material, solange er noch **mindestens einen nicht-ausgeschlossenen Tag**
trägt (ein **tag-loses** Objekt ist nie betroffen), und fällt nur heraus, wenn **alle** seine Tags
ausgeschlossen sind. Die ausgeschlossenen Tags werden zusätzlich aus den Zeilen-Suffixen der
verbleibenden Objekte **und** aus der Übersicht „Tags dieser Woche" entfernt — ein „nicht
ausgewerteter" Tag erreicht Claude damit gar nicht.

**Warum konsistent statt nur Einträge.** Die Spec beschrieb den Filter über „Einträge"; der
Wochenkontext trägt aber auch Aufgaben und Termine mit ihren Tags, und die Tag-Übersicht zählt
Einträge, Aufgaben und Termine zusammen. Nur Einträge zu filtern, hätte ausgeschlossene Tags über
Aufgaben und Termine doch in die Auswertung gelassen — also greift dieselbe Regel überall.

**Globale, persistente Liste — kein Schema-Eingriff.** Die Ausschlussliste ist eine app-weite
Einstellung, beim Öffnen des Auswertungs-Screens vorbefüllt und beim „Übernehmen"
zurückgeschrieben. Sie liegt in `shared_preferences` (nicht im SQLite-Schema); die Daten selbst
bleiben unangetastet. Das Eingabefeld nutzt das Tag-Autocomplete aus E-03 wieder.

Betrifft **Kernkonzept 8 (Wochenauswertung)**. Sauber gebaut und am Gerät bestätigt (feat
`f9397fb`). Nächstes Warteschlangen-Element: **E-04** (OneCalendar erscheint nicht im Teilen-Menü).

---

## Was sich gegenüber Version 6.14 geändert hat

Umsetzung am 8. September 2026 (Session 63, Teil II) — **der Tintenmodus ist jetzt eine mitwachsende,
vertikal scrollbare Endlos-Rolle mit Autoscroll (Weg A).** Der Tinten-Canvas war eine feste,
bildschirmgroße Einzelseite; im Meeting fehlte das Weiterschreiben über den Bildschirmrand hinaus.

**Weg A, umgesetzt.** Die Striche liegen jetzt in Inhalts-Koordinaten (nicht mehr in
Bildschirm-Koordinaten); die gespeicherte Höhe ist die volle Rollenlänge. Beim Schreiben ins untere
Band rollt die Fläche automatisch mit, sodass die Schreibzeile auf komfortabler Höhe bleibt, und die
Rolle wächst nach unten mit. **Stift zeichnet, Finger scrollt:** der M-Pencil ist als Scroll-Gerät
ausgeschlossen und bleibt fürs Zeichnen reserviert — dieselbe Trennung wie die bestehende
Palm-Rejection. Beim Öffnen eines bestehenden Tinten-Eintrags wird die Tinte nur noch auf die
**Breite** eingepasst (nicht mehr in einen bildschirmgroßen Kasten gestaucht); ein langer Eintrag
öffnet in voller Länge zum Weiterschreiben.

**Ohne Schema-Änderung.** Das Ink-Modell speicherte Striche schon immer als absolute Punkte plus
Breite/Höhe — eine beliebig hohe Rolle passt damit unverändert. Der Umbau betraf im Kern genau eine
Datei (`drawing_screen.dart`); Modell, Painter, Repository und der Journal-Screen blieben
unangetastet.

**Kachelung bewusst später.** Die in Weg A mitgenannte Kachelung sehr hoher Rollen für die
Claude-Auswertung ist noch nicht gebaut: Sie betrifft nur die Auswertung, nicht die Schreibfläche.
Eine hohe Rolle wird weiterhin als ein Bild ausgewertet (auf die lange Kante skaliert) — erst bei
Extremlängen sinkt die Auflösung. Der Nachzug lohnt erst, wenn real eine lange Rolle ausgewertet
wurde und sichtbar ist, ab welcher Länge es praktisch kippt.

Betrifft **§2 (Journal-Struktur)**; die Tinten-Schreibfläche ist die Kern-Eingabe im Meeting. Sauber
gebaut und am Gerät bestätigt (feat `095ebb7`). Nächstes Warteschlangen-Element bleibt **E-02**
(„Nicht Auswerten").

---

## Was sich gegenüber Version 6.13 geändert hat

Umsetzung am 8. September 2026 (Session 62) — **eigene Notiz und geteilter/importierter Fremdtext
werden jetzt getrennt gehalten und getrennt dargestellt.** Aus dem Tagesgeschäft gemeldet: In einem
Eintrag, der eine geteilte Nachricht (z. B. eine weitergeleitete Q4-Mail) mit der eigenen Lösung
darüber mischte, war die eigene Notiz optisch nicht vom Fremdtext zu unterscheiden — sie ging in der
Textwand unter.

**Die Trennung ist strukturell, nicht inhaltlich.** Ein Eintrag hatte bisher genau ein Textfeld
(`content`); die App konnte nicht wissen, welcher Teil eigene Notiz und welcher importiert war — sie
erkennt Import nicht am Aussehen des Textes. Neu: **Schema v10** ergänzt `entries.import_body`
(nullable). `content` behält seine Bedeutung — Steffens eigener Text —, weshalb alle Altbestände
korrekt bleiben und kein Datenumbau nötig ist. Der geteilte Text lebt getrennt daneben, dieselbe
Grenze wie bei `ink_text` (selbst geschrieben vs. von außen/Maschine).

**Darstellung.** Die eigene Notiz erscheint als „Stimme" in Blau-Schwarz (`#2A2B48`); liegt ein
Import bei, zusätzlich leicht eingerückt mit feiner Führungslinie. Der geteilte Text steht darunter
in zurückhaltendem Grau, kleiner, nichts gekürzt oder eingeklappt — beim Scrollen bleibt beides
lesbar. Gilt in Journal- **und** Tag-Ansicht. Die Volltextsuche indiziert `import_body` mit.

**Zwei Importquellen füllen das neue Feld.** Beim **Teilen** (ACTION_SEND) landet der Fremdtext im
Import-Feld, das Notizfeld bleibt leer und fokussiert. Auch die **Termin → Eintrag-Brücke** legt den
Termintext (Titel + Beschreibung) ins Import-Feld; das Notizfeld bleibt oben frei für eigene ToDos.
Das Eintrags- bzw. Brücken-Sheet zeigt ein graues Import-Feld nur, wenn tatsächlich Fremdtext
vorliegt. Leeren des Feldes löscht den Import bewusst nicht (Schutz wie bei der Tinten-Auswertung;
Entfernen über das Löschen des Eintrags). Die anderen zwei Brücken-Beine bleiben unverändert
(ein Aufgabentitel ist eigener Text, kein Import).

**Neuer offener Punkt E-04.** Beim Teilen eines Termins aus der App **OneCalendar** taucht Disponere
nicht im System-Dialog auf: Das Manifest meldet nur `text/plain` und `image/*`, ein Kalendertermin
wird aber als `text/calendar`/`.ics` geteilt. Nachzug: Intent-Filter um den Kalender-Typ erweitern
und `.ics` beim Empfang ins `import_body`-Feld leiten.

Betrifft **§2 (Journal-Struktur)** und **Kernkonzept 1 (Tags als Sicht)**. Sauber gebaut und
byte-verifiziert (feat `e756cea`). Nächstes Warteschlangen-Element bleibt **E-02** („Nicht
Auswerten"); danach der Bau von Punkt 4 / Weg A.

---

## Was sich gegenüber Version 6.12 geändert hat

Umsetzung am 4. September 2026 (Session 61) — **drei Ärgernisse aus dem Tagesgeschäft behoben, eine
Architektur-Gabelung entschieden.** Aus der täglichen Nutzung auf dem MatePad gemeldet; die Punkte
1, 2 und 4 als „sehr dringend" markiert.

**1 — Termin-Übernahme verdichtet Leerzeilen.** Weitergeleitete Einladungen (Teams & Co.) bringen
Beschreibungen mit doppelten und dreifachen Leerzeilen mit; unverändert übernommen blähte das den
neuen Eintrag stark auf. Beim Vorbefüllen des Brücken-Sheets werden Zeilen nun rechts beschnitten,
Folgen leerer Zeilen auf **eine** reduziert und Rand-Leerzeilen entfernt — Absatzgrenzen bleiben
erhalten. Rein textliche Aufbereitung, kein Schema-Eingriff.

**2 — Bearbeiten-Sheet nutzbar groß.** Das Inhalt-Feld beim Bearbeiten eines Eintrags war auf vier
Zeilen begrenzt und auf dem 12,2-Zoll-Tablet kaum zu bedienen. Es fasst jetzt acht bis sechzehn
Zeilen (wächst mit, scrollt intern darüber hinaus), und der gesamte Sheet-Körper liegt in einem
Scrollbereich — mit eingeblendeter Tastatur und langem Text läuft nichts mehr über.

**E-03 — Tags schon bei der Übernahme editierbar.** Bisher zeigte das Brücken-Sheet die geerbten
Tags nur als schreibgeschützte Chips (Ändern gehörte ins Bearbeiten-Sheet). Jetzt stehen sie in
einem editierbaren Tag-Feld — demselben wie beim Bearbeiten —, vorbefüllt mit den geerbten Tags und
**immer sichtbar**, sodass man auch eine tag-lose Quelle direkt taggen kann. Gilt für alle drei
Brücken-Richtungen (Eintrag → Aufgabe, Aufgabe → Eintrag, Termin → Eintrag); die editierten Tags
werden kanonisiert.

**Punkt 4 — Tintenmodus, zweite Seite/Autoscroll: Weg A entschieden, noch nicht gebaut.** Der
Tinten-Canvas ist heute eine feste, bildschirmgroße Einzelseite; im Meeting fehlt das
Weiterschreiben. Entschieden wurde **Weg A: eine mitwachsende, vertikal scrollbare Endlos-Rolle mit
Autoscroll** (Alternative B — feste Seiten — verworfen). Striche künftig in Inhalts-Koordinaten
(Viewport + Scroll-Offset), gespeicherte Höhe = volle Rollenlänge; sehr hohe Rollen werden bei der
Claude-Auswertung in überlappungsfreie Kacheln geschnitten; das Einpassen geladener Tinte fittet
dann nur noch auf die Breite. **Bewusst als eigene, fokussierte Coding-Session** — es ist die
Kern-Schreibfläche, die Steffen im Meeting nutzt.

Betrifft **§2 (Journal-Struktur)**, **Kernkonzept 1 (Tags als Sicht)** und **Kernkonzept 3
(Tag-System)**. Die Coding-Fixes waren sauber gebaut und byte-verifiziert (feat `d031935`).
Nächstes Warteschlangen-Element bleibt **E-02** („Nicht Auswerten"); danach der Bau von Punkt 4 /
Weg A.

---

## Was sich gegenüber Version 6.11 geändert hat

Umsetzung am 29. August 2026 (Session 60) — **das dritte Brücken-Bein Termin → Eintrag ist
gebaut.** Long-Press auf die Terminkarte öffnet erstmals ein Aktionsmenü mit der einzigen
Aktion „Zu Eintrag machen"; das `bridge_sheet` erscheint vorbefüllt (Titel, bei vorhandener
Beschreibung nach einer Leerzeile die Beschreibung) mit **fixer, nicht editierbarer
Datumszeile** auf dem Termintag. Der Eintrag erbt die `event_tags`; der Termin bleibt
read-only unverändert. Verdrahtet an beiden Kartenorten — Heute-Panel und vergangene Tage.

**Korrektur einer Annahme aus v6.11 — es war doch ein Schema-Umbau nötig.** v6.11 hielt fest,
`calendar_events` halte `description` bereits lokal (so stand es in der Kalender-Architektur,
Schema v4), und schloss daraus „kein `v8 → v9`". Beim Bauen zeigte sich: der implementierte
Code hatte diese Spalte nie — der Sync las nur `summary` und `location`. Design-Doku und Code
waren an dieser Stelle auseinandergelaufen. Statt es zu umschiffen, wurde die Konsequenz sauber
gezogen: **Schema-Migration `v8 → v9`** ergänzt `calendar_events.description`, der Sync liest
das Feld nun aus der Google-API mit, und die Brücke nimmt es in den Eintragstext. Damit ist die
schon in v4 geplante Beschreibung endlich real — die Doku-Lücke ist mitgeschlossen.

Betrifft **§2 (Journal-Struktur)**, **Kernkonzept 1 (Tags als Sicht)**, die
**Google-Calendar-Anbindung** und die **Persistenz (Schema v9)**. Die Coding-Session war sauber
von der vorangegangenen Architektur-Session (v6.11) getrennt. Nächstes
Warteschlangen-Element bleibt **E-02** („Nicht Auswerten").

---

## Was sich gegenüber Version 6.10 geändert hat

Ein Nachtrag am 28. August 2026 — **neue Anforderung aus der Praxis: das dritte
Brücken-Bein, Termin → Eintrag** (`#Disponere-Versio`). Im Tagesgeschäft ein echter
Showstopper: Ein Termin steht im Journal, man will **auf Knopfdruck** darüber journalen —
bisher gibt es dafür keinen Weg.

Auslöser: Die Brücke verbindet bislang nur **Eintrag ↔ Aufgabe** (v6.5, Session 53). Der
**Termin** ist das dritte Objekt der Perlenkette (Kernkonzept 1), stand aber außen vor — er
ist reine read-only-Anzeige aus dem Kalender, ohne Weg zu einer eigenen Notiz. Es fehlt genau
das eine Bein: aus einem Termin einen Eintrag machen.

**Entscheidung (steht fest):**

- **Auslöser = Long-Press auf die Terminkarte** → neue, einzige Aktion „Zu Eintrag machen".
  Der Termin bekommt dafür **erstmals ein Aktionsmenü** (bisher reine Anzeige) — der einzige
  neue UI-Baustein.
- **Sheet = das bestehende `bridge_sheet.dart`**, vorbefüllt und kürzbar. **Inhalt = Titel
  des Termins**, und **falls vorhanden** nach einer Leerzeile die **Beschreibung**
  (`calendar_events.description`). **Ort und Uhrzeit kommen nicht in den Text** (Ort bewusst
  weggelassen; Tag und Zeit stecken in der Datierung).
- **Datierung = fix auf den Termintag.** Der neue Eintrag ist ein **datierter Eintrag mit
  `display_day` = Termintag** — **kein Datumswähler**. Ein Eintrag aus einem Termin gehört
  definitiv an dessen Tag; soll etwas in einen künftigen Tag wandern, ist das bewusst der
  andere Weg → **Aufgabe**.
- **Verbindung = geteilter Tag.** Der Eintrag **erbt die `event_tags`** des Termins (Kopie
  der Liste, wie bei den anderen zwei Beinen). Der **Termin bleibt unverändert** — beim
  read-only-Kalender ohnehin zwingend.
- **Doppelung akzeptiert.** Termin (geplante Tatsache, mit Uhrzeit) und abgeleiteter Eintrag
  (die Notiz dazu) stehen beide am selben Tag; in der **Tag-Ansicht** sind sie **eine Perle**,
  keine echte Doppelung. **Kein Ausblenden** des Termins — das erforderte eine an die Event-ID
  gekoppelte, persistente Ausblend-Liste gegen den read-only-Sync und liefe dem Brücken-Prinzip
  („Quelle bleibt unverändert") zuwider; bewusst **nicht** für v1.0.

**Kein Schema-Umbau.** Alles nutzt vorhandene Felder: `calendar_events.description`,
`entries.display_day` und die bestehenden `event_tags` / `entry_tags`. Kein `v8 → v9`.

Betrifft **§2 (Journal-Struktur)**, **Kernkonzept 1 (Tags als Sicht)** und die
**Google-Calendar-Anbindung**. **Architektur in dieser Session (28.08.) geklärt; Umsetzung in
einer eigenen Coding-Session danach** — Architektur- und Coding-Session bleiben getrennt. Als
Showstopper aus dem Tagesgeschäft rückt das Bein **vor E-02** in der Warteschlange.

---

## Was sich gegenüber Version 6.9 geändert hat

Ein Nachtrag am 26. August 2026 — **neue Anforderung aus der Praxis: Tags aus der
Wochenauswertung ausschließen** (`#Disponere-Versio`, Ideen-Eingang E-02).

Auslöser: Die Wochenauswertung wertet bisher **ausnahmslos alle** Tags aus. Manche Tags
gehören aber nicht in die Wochen-Zusammenfassung — Privates, oder `#Wochenauswertung`
selbst, das sich sonst Woche für Woche in die nächste spiegelt.

**Entscheidung (steht fest):**

- **Standard = alle Tags werden ausgewertet.** Nichts ändert sich, solange man nichts
  einträgt.
- **Neues Feld „Nicht Auswerten"** im Wochenauswertungs-Screen nimmt die auszunehmenden
  Tags auf.
- **Filter greift auf Tag-Ebene, nicht auf Eintragsebene.** Ein Eintrag bleibt im Material,
  solange er noch **mindestens einen nicht-ausgeschlossenen Tag** trägt; ein **tag-loser**
  Eintrag ist nie betroffen. Er fällt nur dann ganz heraus, wenn **alle** seine Tags
  ausgeschlossen sind. So verschwindet mit `#Privat` nur, was ausschließlich privat ist —
  ein Eintrag, der zugleich `#Projekt` trägt, bleibt in der Auswertung.
- **Persistenz = globale Einstellung.** Die Ausschlussliste lebt app-weit, nicht pro Woche.
  Bei jeder neuen Wochenauswertung ist das Feld „Nicht Auswerten" mit dieser Liste
  **vorbefüllt** („aus der Vorwoche gezogen"); Änderungen im Feld schreiben in die globale
  Liste zurück, sodass die nächste Woche den aktuellen Stand erbt. Man pflegt die Liste
  also einmal, sie trägt weiter.

**Größe:** halbe Session — ein UI-Feld plus ein Filter beim Kontext-Aufbau der
Wochenauswertung und die persistente Ausschlussliste. **Kein Claude-/Prompt-Umbau, kein
Schema-Zwang:** die Liste liegt als **Einstellung** (die genaue Ablage — eigene
Settings-Zeile vs. vorhandener Settings-Mechanismus — ist eine **reversible**
Detailentscheidung für die Coding-Session). Reine Filter-/UI-Änderung.

Betrifft **Kernkonzept 8 (Wochenauswertung)**. Triage im Chat abgeschlossen (26.08.);
Umsetzung in einer eigenen kleinen Coding-Session — Triage und Coding bleiben getrennt.

---

## Was sich gegenüber Version 6.8 geändert hat

Reiner Doku-Durchgang am 24. August 2026 (Session 57) — **Status-Drift bereinigt, kein Code, kein Verhalten.** Drei Nachträge (N3/F2/F3) aus der Fable-Review vom 12. August:

- **N3 — Status-Marker in der Feature-Tabelle nachgezogen.** Der Feature-Block „Teilen & Bilder" und drei Statuszeilen standen noch auf ⏳, obwohl in den Sessions 43–47 gebaut: „Bild als Eintragsinhalt" (Schema v7), „Teilen: Disponere als Empfangsziel" und „Teilen: aus Disponere heraus". Alle auf ✅ gehoben; die beiden veralteten Selbst-Notizen zur Drift entfernt. Der echt noch geplante Rest (Perlenkette v2.0, Dokument-Import, Backup) bleibt bewusst ⏳.
- **F2 — Design-Doc `disponere_design_v2_0.md` (in place).** §4a um den Satz ergänzt, dass offene, **heute fällige** Aufgaben als einzige zugelassene Ergänzung auch im heutigen Journal-Block stehen (v6.1 §2; Termine und überfällige Aufgaben bleiben im Heute-Panel, erledigte verschwinden aus beidem). Status-Kopf von „noch nicht umgesetzt" auf „umgesetzt" nachgezogen. Die bewusste **Dunkel-Chrome-Ausnahme** (Foto-Oberflächen: Vollbild-Viewer, Scrim-Button im Eintrags-Sheet) als einzige Abweichung vom Hell-Prinzip §1 festgehalten.
- **F3 — `app_colors.dart`-Kommentar** von „Design v1.0" / `design_v1_0.md` auf **v2.0** korrigiert (reine Kommentarzeile, kein Verhalten).

Kein Schema-Eingriff, keine Paketänderung. Betrifft ausschließlich Dokumentation und einen Quelltext-Kommentar.

---

## Was sich gegenüber Version 6.7 geändert hat

Umsetzung am 23. August 2026 (Session 56) — **die Bild-Verkleinerung (E-01) ist gebaut.**

Bild-Attachments erscheinen jetzt in der Eintragskarte als **kompaktes Vorschau-Quadrat**
(~72 px Kantenlänge, Motiv quadratisch beschnitten über `BoxFit.cover`, zentriert) statt der
bisherigen großen bzw. höhenbegrenzten Darstellung — **gleich in Journal-Tagesansicht und
Tag-Ansicht**. Antippen öffnet weiterhin die **unveränderte** Vollbild-Ansicht
(`ImageViewerScreen`). In der Tag-Ansicht ist die Miniatur damit erstmals antippbar (Vollbild),
wie in v6.7 gefordert — Ansehen, kein Bearbeiten, konsistent zu den dort bereits antippbaren
Tag-Chips.

Die beiden zuvor getrennten Bild-Darstellungen (Journal volle Breite / Tag-Ansicht
`maxHeight 160`) sind zu **einem geteilten Widget** `lib/widgets/entry_image_thumb.dart`
(`EntryImageThumb`) zusammengeführt — eine Quelle der Wahrheit, damit ein Bild überall gleich
aussieht (genau die Anzeige-Drift, die E-01 schließt). **Kein Schema-Eingriff**, reine
Anzeige-Änderung.

Auf dem MatePad bestätigt (Quadrat in Journal + Tag-Ansicht, Antippen → Vollbild in beiden).
Betrifft §2 (Journal-Struktur) und den Feature-Block „Teilen & Bilder" (Feature 1).

---

## Was sich gegenüber Version 6.6 geändert hat

Ein Nachtrag am 21. August 2026 — **Bild-Anzeige in der Eintragskarte verkleinert**
(`#Disponere-Versio`, aus Disponere selbst gemeldet; Ideen-Eingang E-01).

Auslöser: In der Journal-Tagesansicht rendert ein Bild-Attachment bislang **groß** (volle
Kartenbreite). Bei einem aus einem Instagram-Reel geteilten Standbild fällt zusätzlich die
**grobe Quellauflösung** auf — beide Beobachtungen löst dieselbe Änderung.

**Entscheidung (steht fest):** Bild-Attachments erscheinen in der Eintragskarte als **kleines
Vorschau-Quadrat** — eine kompakte, quadratische Miniatur, die das **Motiv** zeigt (kein
generisches Symbol-Icon, damit man auf einen Blick sieht, *welches* Bild). Antippen öffnet
weiterhin das **Vollbild** (bestehender Viewer). Bewusst *nicht* gewählt wurde ein reines
Symbol-Icon (Motiv nicht erkennbar) und die bisherige große Darstellung (dominiert die Karte,
macht das Journal weniger scannbar). Die grobe Quellauflösung ist damit nebenbei entschärft —
klein wirkt schärfer.

**Gilt generell** — Journal-Tagesansicht *und* Tag-Ansicht dieselbe kompakte Quadrat-Darstellung,
damit ein Bild überall gleich aussieht. (Die Tag-Ansicht zeigt seit Session 48 bereits eine
begrenzte Miniatur, `maxHeight 160` — sie wird auf dieselbe Quadrat-Form gezogen.)

**Reversible Detailentscheidungen für die Coding-Session** (markiert, umkehrbar): Kantenlänge des
Quadrats ~72 px; Motiv quadratisch beschnitten (`BoxFit.cover`, zentriert) statt mit Rändern
eingepasst; das Vollbild bleibt unverändert. Reine **Anzeige-Änderung** an der bereits gebauten
Bild-Ablage (Feature 1) — **kein Schema-Eingriff**.

Betrifft §2 (Journal-Struktur) und den Feature-Block „Teilen & Bilder" (Feature 1). Umsetzung in
einer kleinen eigenen Coding-Session; Triage und Coding bleiben getrennt.

---

## Was sich gegenüber Version 6.5 geändert hat

Fix-Session am 19. August 2026 (Session 54) — **zwei Review-Befunde behoben.**

**M1 — Tag-Umbenennen erfasst jetzt auch die Kalenderseite.** Bisher schrieb das Umbenennen
einen Tag nur durch Einträge und Aufgaben; die Kalenderquellen (`calendar_source_tags`) und die
daraus materialisierten Termine (`event_tags`) blieben stehen — ein umbenannter Tag zerfiel an
der Kalendergrenze, entgegen der Perlenkette (Kernkonzept 1: ein Tag = eine Sicht über alles).
Jetzt zieht das Umbenennen still auch die Kalenderquellen nach und materialisiert deren Termine
neu — **ohne Dialog, symmetrisch** zu Einträgen und Aufgaben (Architektur-Entscheidung A, mit
Steffen bestätigt). Alle Inhaltstypen nutzen dieselbe Remap-Regel — eine Quelle der Wahrheit für
Tag-Identität. Nebenbei behoben: die Persistenz des Umbenennens wird nun **abgewartet**
(fehlendes `await`).

**F1/N1 — DST-sichere Tagesarithmetik.** Zwei Stellen im Google-Kalender-Dienst rechneten
Tagesgrenzen über `Duration(days: 1)` — an Sommer-/Winterzeit-Grenzen kann das einen Tag daneben
landen. Beide nutzen jetzt die Konstruktorform `DateTime(y, m, d − 1)`, die Tagesgrenzen korrekt
normalisiert und die Zeitzone nicht anfasst. Der bewusste „Zeitzonen-Preis der Tages-Keys"
(unten in den offenen Punkten) bleibt davon unberührt — das ist ein anderer, geflaggter Trade-off.

Auf dem MatePad bestätigt (Umbenenn-Kette über Eintrag + Aufgabe + Kalenderquelle). Betrifft
Kernkonzept 1 (Tags als Sicht) und die Kalender-Einblendung.

---

## Was sich gegenüber Version 6.4 geändert hat

Umsetzung am 18. August 2026 (Session 53) — **die Brücke Eintrag ↔ Aufgabe ist gebaut.**
Beide Richtungen laufen über ein gemeinsames, winziges Sheet (`lib/widgets/bridge_sheet.dart`)
mit vorbefülltem, kürzbarem Titel bzw. Inhalt, den geerbten Tags (schreibgeschützt) und einer
Datumszeile. **Eintrag → Aufgabe** liegt im bestehenden Long-Press-Aktionsblatt des Eintrags
(neben Teilen/Löschen) als „Zu Aufgabe machen"; das Datum ist optional (eine Aufgabe ohne
Fälligkeit ist zulässig). **Aufgabe → Eintrag** liegt als Long-Press direkt auf der Aufgabenkarte
(Heute-Panel und Übersicht) und öffnet das Sheet ohne Umweg; das Datum ist erforderlich und wird
zum Anzeige-Tag des neuen, datierten Eintrags (`done`/`dueTime` fallen weg, Bilder bleiben an der
Quelle). Verbindung = geteilter Tag (Tag-Vererbung durch Kopieren der Liste); beide Quellen bleiben
unverändert. Wie in v6.4 entschieden **kein Schema-Umbau** — nur vorhandene Felder (`Task.dueDay`,
`entries.display_day`) und die bestehenden `entry_tags` / `task_tags`.

Auf dem MatePad bestätigt (beide Richtungen). Betrifft §2 (Journal-Struktur), Kernkonzept 1
(Tags als Sicht) und §6 (Aufgaben).

---

## Was sich gegenüber Version 6.3 geändert hat

Ein Nachtrag am 17. August 2026 — **neue Anforderung aus der Praxis: die Brücke
zwischen Eintrag und Aufgabe** (`#Disponere-Versio`, absolute Priorität).

Auslöser: Ein Gedanke wird als Journaleintrag notiert und soll zur Aufgabe werden —
oder eine Aufgabe soll als vorbereiteter Inhalt an einem künftigen Tag aufsurfen.
Bisher gibt es keinen Weg, das eine aus dem anderen zu erzeugen; man legt beides von
Hand doppelt an. Die App verbindet Eintrag, Aufgabe und Termin ohnehin über Tags
(Kernkonzept 1) — es fehlt nur der eine Handgriff, der die zwei Seiten derselben Perle
mit einem Knopf verbindet.

**Zwei Richtungen, je ein Knopf:**

1. **Aus einem Eintrag eine Aufgabe.** Titel aus dem `content` des Eintrags (bei einem
   Tinten-Eintrag aus dem erkannten `inkText`); das eingegebene Datum wird zum
   **`dueDay`** (nur Tag, keine Uhrzeit). Bilder bleiben **am Eintrag** — die Aufgabe
   kennt keine Anhänge; der geteilte Tag hält beide zusammen, das Bild bleibt über die
   Tag-Ansicht erreichbar.
2. **Aus einer Aufgabe ein Eintrag.** Inhalt aus dem `title` der Aufgabe; das
   eingegebene Datum wird zum **`displayDay`** — der neue Eintrag ist ein **datierter
   Eintrag** (Session 51): er surft nur am gewählten Tag auf und wartet bis dahin still.
   Hat die Aufgabe schon einen `dueDay`, öffnet der Datumsdialog direkt darauf. `done`
   und `dueTime` fallen weg — der Eintrag kennt beide nicht.

**Das winzige Sheet (beide Richtungen).** Der Knopf öffnet kein leeres Formular, sondern
ein knappes Sheet mit **vorbefülltem, kürzbarem** Titel bzw. Inhalt und dem Datumswähler.
„Ein Knopf, dann das Datum" — aber man sieht und kürzt, was entsteht, damit nicht ein
ganzer Absatz als Aufgabentitel landet.

**Verbindung = der geteilte Tag (Architektur-Entscheidung, steht fest).** Das neue Objekt
**erbt die Tags** der Quelle; damit sind Eintrag und Aufgabe über die Tag-Ansicht
verbunden — die Perlenkette wie gebaut (Kernkonzept 1). Danach leben beide
**eigenständig**. Bewusst *nicht* gewählt wurde eine harte DB-Verknüpfung (Fremdschlüssel,
spiegelnde Änderungen): Aufgabe (abhakbar) und Eintrag (nicht) haben verschiedene
Lebenszyklen; eine feste Kopplung liefe dem Prinzip zuwider. Die Quelle bleibt bei beiden
Richtungen **unverändert** (kein Mutieren, kein Rückverweis-Marker in v1.0 — reversibel
nachrüstbar).

**Kein Schema-Umbau.** Beide Richtungen nutzen vorhandene Felder: `Task.dueDay` und — seit
Schema v8 — `entries.display_day`; die geerbten Tags gehen in die bestehenden `entry_tags`
/ `task_tags`. Kein `v8 → v9` nötig.

Betrifft §2 (Journal-Struktur), Kernkonzept 1 (Tags als Sicht) und §6 (Aufgaben).
**Architektur in dieser Session (17.08.) geklärt; Umsetzung in einer eigenen
Coding-Session danach** — Architektur- und Coding-Session bleiben getrennt. Das v1.0-Ziel
rutscht dafür bewusst nach hinten (statt die Brücke halbgar vor dem Urlaub hineinzudrücken).

---

## Was sich gegenüber Version 6.2 geändert hat

Umsetzung am 14. August 2026 (Session 51) — **der datierte Eintrag ist gebaut.**

- **Anzeige-Semantik entschieden:** Ein datierter Eintrag surft **nur am gewählten
  Tag** auf — er wartet still bis dahin und erscheint dann im Journal dieses Tages;
  am Erstelltag ist er nicht sichtbar. Damit ist die in v6.2 offen gelassene
  Gabelung geschlossen (Rezept-Fall: heute mit Bild anlegen, erst am Kochtag sehen).
- **Umgesetzt:** optionales Anzeige-Day am Eintrag (**Schema-Migration v7 → v8**,
  neue Spalte `entries.display_day`; kein Umbau an `Task` oder `attachments`). Überall,
  wo ein Eintrag einem Kalendertag zugeordnet wird — Journal (heute / vergangene Tage),
  Tag-Ansicht und Wochenauswertung — zählt nun der Anzeige-Tag, falls gesetzt (sonst der
  Zeitstempel-Tag). So liegt ein Eintrag überall an genau einem Tag. **Kein Abhaken,
  keine Checkbox** — er ist keine Aufgabe.
- **Setzen / Ändern / Entfernen** im Eintrags-Sheet über einen Datumswähler („Für einen
  Tag vormerken"); ein leises Kalender-Icon kennzeichnet einen vorgemerkten Eintrag in
  der Karte.
- **Nebenzug:** `flutter_localizations` mit `Locale('de')` ergänzt, damit der
  Material-Datumsdialog (und alle Standard-Widgets) deutsch erscheinen.

Betrifft §2 (Journal-Struktur). Reine, kleine Schema-Erweiterung am Eintrag wie in v6.2
vorgezeichnet.

---

## Was sich gegenüber Version 6.1 geändert hat

Ein Nachtrag am 13. August 2026 — **neue Anforderung aus der Praxis: der datierte
Eintrag.**

Auslöser: Ein Rezept (Text **und** Bild) sollte für einen künftigen Tag (Freitag)
hinterlegt werden. Dabei fielen zwei Fähigkeiten auseinander, die dieser Fall beide
braucht:

- Ein **Eintrag** kann ein Bild tragen (Feature „Bilder ablegen"), hängt aber am Tag,
  an dem er angelegt wird — er lässt sich nicht auf einen künftigen Tag legen.
- Eine **Aufgabe** surft an einem gewählten künftigen Tag auf, trägt aber keinen
  Inhalt außer Titel und Tags — kein Bild, kein Rumpf.

Kein Inhaltstyp kann heute **beides**: Bild *und* „erscheint erst an einem gewählten
Tag".

**Entscheidung (steht fest):** Gelöst wird über einen **datierten Eintrag** — der
Eintrag bekommt ein **optionales Anzeige-Day** und surft an dem gewählten Tag im
Journal auf. **Kein Abhaken, keine Checkbox:** er liegt an dem Tag vor, er ist keine
Aufgabe. Die **Idee der Aufgabe bleibt unangetastet** (Titel, Tags, Fälligkeit,
abhakbar) — bewusst *nicht* gewählt wurde, `Task` um Bild/Rumpf zu erweitern (das
hätte eine `task_attachments`-Tabelle plus Rumpf-Feld gebraucht und die Aufgabe
verwässert).

Betrifft §2 (Journal-Struktur) und führt einen Inhaltstyp neben Eintrag und Aufgabe
ein. Voraussichtlich nur eine **kleine Schema-Erweiterung am Eintrag** (optionales
Anzeige-Day), kein Umbau an `Task` oder `attachments`. **Umsetzung: nächste Session
(Kopf-Thema).** — *umgesetzt in Session 51 (14.08.2026), siehe Block „gegenüber v6.2";
Anzeige-Semantik entschieden: nur am gewählten Tag.*

---

## Was sich gegenüber Version 6.0 geändert hat

Ein Nachtrag am 05. August 2026 — **Aufgaben-Anzeige im Journal präzisiert**
(`#Disponere-Versio`):

- **Offene, heute fällige Aufgaben erscheinen jetzt auch im heutigen Journal-Block**, nicht
  mehr nur im Heute-Panel. Damit wird das Prinzip „Heute = freie Schreibfläche" bewusst
  gelockert: die einzige zugelassene Ergänzung im heutigen Block sind die heute fälligen
  offenen Aufgaben.
- **Wird eine Aufgabe als erledigt markiert, verschwindet sie sofort** aus dem heutigen
  Journal-Block und aus dem Heute-Panel.
- **Offene, überfällige Aufgaben bleiben nur im Heute-Panel** — sie werden nicht in den
  heutigen Journal-Block gezogen, gehen aber auch nicht verloren.
- **Der historische Rückblick bleibt unangetastet:** blättert man zu einem vergangenen Tag,
  steht die Aufgabe weiterhin in dessen Tagesblock (v6.0-Regel, siehe §2). Der Journal-Record
  eines Tages bildet also weiter ab, was an dem Tag fällig war — auch nach dem Erledigen.

Betrifft §2 (Journal-Struktur) und §6 (Aufgaben). Reine Anzeige-/Anforderungs-Präzisierung,
keine Schema-Änderung. Umsetzung nach dem Feature-Block „Teilen & Bilder".

---

## Was sich gegenüber Version 5.0 geändert hat

Zwei Nachträge, beide am 01. August 2026:

- **Ideen-Erfassung über zwei Meta-Tags in Disponere selbst.** `#Disponere-Versio`
  sammelt Ideen/Anforderungen, die zügig — möglichst in der aktuellen Version — integriert
  werden sollen; `#Disponere-Visio` sammelt Feature-Ideen für künftige Versionen. Die Inhalte
  beider Tags werden regelmäßig in dieses Claude-Projekt gespiegelt. Damit dokumentiert
  Disponere seine eigene Weiterentwicklung — dieselbe Versio-/Visio-Trennung, die das
  Anforderungsdokument zwischen „v1.0" und „v2-Ausblick" zieht, nur als lebende Einträge.
- **Neuer Feature-Block „Teilen & Bilder" (`#Disponere-Versio`, absolute Priorität).** Drei
  zusammenhängende Anforderungen: Bilder in Disponere ablegen · Disponere als Empfangsziel im
  System-Teilen-Dialog (Geteiltes landet im Journal des aktuellen Tages) · aus Disponere heraus
  teilen. Alles **reines AOSP-Android, GMS-frei** — funktioniert auf dem HMS-MatePad ohne
  Google-Dienst. **Architektur-Entscheidung:** der Empfangsweg läuft über ein **natives
  MethodChannel** in `MainActivity`, nicht über das Plugin `receive_sharing_intent` (robuster
  auf HMS, in derselben Werkzeuglinie wie FreeScript-PlatformView und AppAuth). Bilder als
  Eintragsinhalt erfordern **Schema-Migration v6 → v7**.

---

## Was sich gegenüber Version 4.0 geändert hat

Version 4.0 stand nach Session 27 und war ein großer Sammel-Nachzug. Seither (Sessions 28–40)
sind die beiden letzten offenen 🟡-Core-Punkte gefallen — **Theme** und **Claude-Anbindung** —
und das Journal-Layout wurde auf Design v2.0 umgestellt. **Disponere ist damit funktional
vollständig für v1.0.** Die Änderungen im Einzelnen:

- **Theme (hell) umgesetzt** — von „entschieden, Umsetzung offen" auf ✅. Über **alle**
  Screens ausgerollt (Journal in Session 29, die übrigen fünf Screens in Session 39). Es war
  der zuletzt verbliebene 🟡-Core-Funktionspunkt für v1.0.
- **Anthropic-Konto wieder frei / API läuft** — der wochenlange Blocker (Organisation durch
  automatische Safeguards gesperrt) ist aufgehoben, Guthaben in der Console bestätigt
  (Session 37/38). Der Zugang steht von 🟡 Core ⏳ auf ✅.
- **Claude-Anbindung abgenommen (Session 38)** — Tinten-Auswertung, Wochenauswertung und
  Suche wurden erstmals gegen die laufende API auf dem MatePad abgenommen. Transkription auf
  Anhieb makellos (inkl. Umlauten), Wochenauswertung ohne Halluzination. Die „Abnahme steht
  aus"-Vorbehalte aus v4.0 entfallen.
- **Journal-Layout auf Design v2.0** — heutige **Termine und Aufgaben** wandern in ein
  seitliches **Heute-Panel** (Overlay, Session 33); die Heute-Spalte ist freie Schreibfläche
  (Datumskopf, Tagesinfo-Band, eigene Einträge). Vergangene Tage werden nach **`#Tag`
  gruppiert** (Session 35); Tagesinfo erscheint als **`Wrap`-Band** (drei nebeneinander,
  Session 36). Zwei kleine Layout-Bugs gefixt (Session 37). Die alte Sektionsreihenfolge
  TAGESINFO → TERMINE → AUFGABEN → Einträge lebt weiter in der Tag-Ansicht.
- **Neuer Screen: Tag-Ansicht (Session 31)** — „alles zu einem Tag über alle Tage" als reine
  Lese-Ansicht, über antippbare `#Tag`-Chips erreichbar. Die Realisierung des Prinzips
  „Tag-Seite = gefilterte Sicht" aus Kernkonzept 1.

---

## Vision

Disponere ist eine Android-App für das Huawei MatePad Pro. Herzstück ist das handschriftliche
Notieren mit dem M-Pencil. Gedanken werden nicht nur festgehalten, sondern durch Tags
strukturiert und miteinander verknüpft — über ein einziges, durchgehendes Journal.

Disponere ist Open Source — gebaut für einen Nutzer, offen für alle. Und ein Beispiel
sinnvoller Mensch-KI-Zusammenarbeit: Claude ist von Anfang an Teil der App.

---

## Ideen-Erfassung: `#Disponere-Versio` / `#Disponere-Visio`

Disponere dokumentiert seine eigene Weiterentwicklung mit zwei Meta-Tags in der App selbst:

- **`#Disponere-Versio`** — Ideen und Anforderungen, die **zügig, möglichst in der aktuellen
  Version** integriert werden sollen.
- **`#Disponere-Visio`** — Feature-Ideen für **künftige Versionen**.

Die Inhalte beider Tags werden regelmäßig in das Claude-Projekt gespiegelt und von dort ins
Anforderungsdokument überführt (Versio → v1.0-Abschnitte, Visio → v2-Ausblick). So ist die
Ideen-Pipeline dieselbe Perlenkette wie der Rest der App: getaggte Einträge, die an der
richtigen Stelle auftauchen.

---

## Zielgerät

| Eigenschaft | Wert |
|---|---|
| Gerät | Huawei MatePad Pro (MRDI-W09) |
| System | Android 12 / EMUI (HMS Core, kein Google) |
| Eingabe | Huawei M-Pencil (Stift erste Priorität) + Tastatur |
| Handschrift-Engine | Huawei FreeScript — systemweit, on-device, offline, Google-frei |

---

## Technologie

| Entscheidung | Wahl | Begründung / Status |
|---|---|---|
| Framework | Flutter | Eine Codebasis, gute Stylus-Unterstützung |
| Handschrift → Text | FreeScript via natives `EditText` (PlatformView, Hybrid Composition) | On-device, offline; Flutters Scribe-Weg auf dem MatePad nicht nutzbar ✅ |
| Handschrift → Tinte | Canvas, Speicherung als Strichdaten (Vektoren) | Bleibt editierbar; PNG nur als Render-Version für die Auswertung ✅ |
| OCR gedruckter Text | Huawei ML Kit | Nur für Dokument-Import; kann **keine** Handschrift |
| Persistenz | lokal: **SQLite** (`sqflite`), Schema v9 | Migration vollzogen (zuletzt v9: `description` am Kalender-Termin; v8: `display_day` am Eintrag); abfragbar nach Datum / Tag / Zeitraum ✅ |
| Kalender | Google Calendar API, **read-only**, OAuth via `flutter_appauth` (PKCE) | Kein GMS nötig; Token im Android Keystore ✅ |
| KI-Integration | Claude (Anthropic API), Modell `claude-sonnet-5`, Direktaufruf ohne Proxy | Zwei nutzerausgelöste Funktionen ✅, gegen die laufende API abgenommen (Session 38) |
| Lokalisierung | `flutter_localizations`, `Locale('de')` | Deutsch als einzige Sprache; für die deutschen Material-Dialoge (Datumswähler) ✅ |
| Theme | ein helles Theme, eine Akzentfarbe | Umgesetzt, über alle Screens ausgerollt ✅ |
| Lizenz | Open Source | GitHub, frei zugänglich |

**Pakete:** `sqflite`, `path`, `path_provider`, `flutter_secure_storage`, `flutter_appauth`, `http`, `image_picker`, `share_plus`, `flutter_localizations`.

---

## Kernkonzepte

### 1. Ein Journal, Tags als Sicht ✅
- Es gibt **ein** durchgehendes Journal (Tageszeitachse). Kein Datei-pro-Tag, kein Journal-pro-Projekt.
- „Projekte" (z.B. Wasser, Wärme, MBS) sind **Tags**, keine eigenen Journale.
- Eine **Tag-Seite ist eine gefilterte Sicht** über das eine Journal; ein **„Tag" (Datum) ist eine
  Abfrage**, keine Datei. Realisiert als **Tag-Ansicht** (eigener Screen, siehe Funktionen):
  alles zu einem `#Tag` über alle Tage, per Chip-Tap erreichbar. ✅
- Die lokale DB ist nach Datum / Tag / Zeitraum abfragbar. Einträge, Aufgaben und Termine haben
  **dieselbe Form der Tag-Abfrage** (normalisierte Verknüpfungstabellen mit `tag_key`).

### 2. Daily Journal ✅
- Beim ersten Start eines Tages wird automatisch eine neue Journal-Sicht angelegt.
- Das Journal ist die zentrale Arbeitsfläche; jeder Eintrag trägt Datum und Uhrzeit. ✅
- **Heute = freie Schreibfläche.** Der heutige Block zeigt Datumskopf, Tagesinfo-Band, die
  eigenen Einträge und — als einzige zugelassene Ergänzung — die **offenen, heute fälligen
  und überfälligen Aufgaben** *(überfällige seit E-10, v6.24)*. Sonst nichts, was von der Schreibfläche ablenkt.
- **Heute-Panel (seitliches Overlay):** heutige **Termine** liegen ausschließlich in dieser
  von rechts einblendbaren Schublade, nicht in der Journal-Spalte. **Aufgaben** liegen dort
  ebenfalls — offene, heute fällige und überfällige zusätzlich im heutigen Journal-Block
  (siehe unten). Aufgaben sind im Panel direkt abhakbar; ein Badge
  zählt heutige Termine + offene Aufgaben. *(Design v2.0 §4a/§5.)*
- **Google Calendar:** Termine erscheinen automatisch als vor-getaggte Einträge mit Zeit —
  heute im Heute-Panel, an vergangenen Tagen im jeweiligen Tagesblock. ✅
- **Aufgaben-Anzeige nach Zustand:**
  - *offen, heute fällig* → im **heutigen Journal-Block UND im Heute-Panel**;
  - *als erledigt markiert* → verschwindet sofort aus heutigem Journal-Block und Panel;
  - *offen, überfällig* → im **heutigen Journal-Block** (zuerst, rotes Kästchen, „seit
    TT.MM.“) **und im Heute-Panel** *(E-10, v6.24; vorher nur Panel)*;
  - *an ihrem Fälligkeitstag in der Vergangenheit* → weiterhin im jeweiligen historischen
    Tagesblock (Journal-Record). ✅ *(Modell präzisiert in v6.1.)*
- **Datierter Eintrag:** ein Eintrag kann ein **optionales Anzeige-Day** tragen. Dann surft er
  **nur an diesem Tag** im Journal auf (nicht am Erstelltag) — vorbereiteter Inhalt (Text,
  Bild, Tinte), der an seinem Tag vorliegt. **Kein Abhaken, keine Checkbox** — er ist keine
  Aufgabe. Zugeordnet wird ein Eintrag überall (Journal, Tag-Ansicht, Wochenauswertung) über
  seinen Anzeige-Tag, falls gesetzt, sonst über den Zeitstempel-Tag. ✅ *(Schema v8,
  Session 51.)*
- **Vergangene Tage nach `#Tag` gruppiert:** je Tag ein Datumskopf, tag-lose Notizen oben,
  darunter ein Cluster pro `#Tag` (nach erster Uhrzeit sortiert, neu nach alt). Ein Eintrag
  mit mehreren Tags erscheint unter jedem — Mehrfach-Auftauchen ist der Normalfall.
  *(Design v2.0 §4b.)*
- **Alte Sektionsreihenfolge** TAGESINFO → TERMINE → AUFGABEN → Einträge gilt nicht mehr im
  Journal, wohl aber weiter innerhalb eines Tages in der **Tag-Ansicht** (siehe Kernkonzept 1
  und Funktionen).

### 3. Tag-System ✅
- **Mehrfach-Tags pro Eintrag**, `#`-getrennt (`#MBS #ValSys #Vertrag`). Ein Tag = ein Wort. ✅
- Tags können nachträglich hinzugefügt / entfernt werden (über Editierbarkeit). ✅
- **Tag-Register mit Normalisierung:** Schreibvarianten werden case-insensitiv zusammengeführt
  (`ValSys` = `valsys` → ein Tag). Kanonische Schreibweise = **case-preserving, „erste
  Schreibweise gewinnt"** (Akronyme / deutsche Substantive bleiben lesbar). ✅
- **Autocomplete:** Vorschlags-Chips zum getippten Fragment; bei keinem Treffer Fuzzy-Vorschlag
  „Meintest du …?" (Levenshtein). An beiden Eingabewegen. ✅
- **Tag-Verwaltung / Umbenennen:** Durchschreiben über alle Einträge, **Aufgaben und
  Kalenderquellen** (samt materialisierter Termine), case-insensitiver Merge, Nutzungszähler
  — der Hebel gegen die reihenfolge-abhängige Kanonisierung. ✅

### 4. Zwei Eingabe-Modi ✅
- **Text-Modus:** Stift (FreeScript) **oder** Tastatur → gespeichert als **Text** → durchsuchbar,
  von Claude lesbar. ✅
- **Tinten-Modus:** Canvas → gespeichert als **Strichdaten (Vektoren)**, **keine** Umwandlung →
  bleibt Handschrift, editier- und weiterschreibbar. Tinten-Editor mit Weiterschreiben, Radierer,
  Orientierungs-Fit. ✅
- Begründung Strichdaten statt PNG: „Editierbarkeit" ist 🟡 Core — ein nicht weiterbearbeitbarer
  Tinten-Eintrag würde das brechen. Ein PNG entsteht nur **flüchtig** als Render-Version für die
  Claude-Auswertung und wird nicht gespeichert.

### 5. Daily Info (Tagesinfo) ✅
- Eigenes Band oben im Tagesblock, durch **leichte Grautönung und Beschriftung** abgehoben —
  nicht durch eine eigene Farbe.
  *(Ersetzt die Formulierung „farblich abgesetzt" aus v3.0; sie kollidierte mit dem
  Ein-Akzentfarben-Prinzip des entschiedenen Themes.)*
- **Darstellung als `Wrap`:** die Tagesinfo-Karten stehen **nebeneinander**, drei pro Zeile,
  ab der vierten Umbruch — heute wie an vergangenen Tagen dasselbe Widget. *(Design v2.0,
  Session 36.)*
- Zeigt menschlichen Kontext für den Tag (was ist heute bei Menschen im Umfeld los).
- Freier Text, ein Eintrag pro Zeile; je Eintrag ein Datum oder eine Zeitspanne (von/bis).
- Erscheint automatisch im Journal aller betroffenen Tage.
- Klar getrennt von Aufgaben und Kalenderterminen.

### 6. Aufgaben ✅
- Jederzeit erstellbar; Datum und Uhrzeit optional.
- Am Fälligkeitstag automatisch im Journal; klar unterscheidbar von Kalenderterminen. Anzeige
  nach Zustand: offen & heute fällig → heutiger Journal-Block + Heute-Panel; erledigt →
  verschwindet aus beidem; offen & überfällig → nur Heute-Panel; im historischen Tagesblock
  bleibt die Aufgabe an ihrem Fälligkeitstag sichtbar. *(Details §2, präzisiert in v6.1.)*
- Eigener Aufgaben-Übersicht-Screen; Aufgaben sind tag-abfragbar wie Einträge.
- **Brücke zum Eintrag (umgesetzt v6.5, Session 53):** per Knopf aus
  einer Aufgabe einen (datierten) Eintrag erzeugen und umgekehrt aus einem Eintrag eine
  Aufgabe. Verbindung = geteilter Tag (Tag-Vererbung, Kernkonzept 1), danach eigenständig.
  Details im Änderungsblock „gegenüber Version 6.4".

### 7. Suche ✅ *(neu gegenüber v3.0)*
- Volltext über `content` **und** `ink_text` — also auch über den von Claude erkannten
  Handschrift-Text. Ohne sie wäre der erkannte Text gespeichert, aber unauffindbar.
- **Läuft offline** gegen die lokale DB; keine Netz- und keine API-Abhängigkeit.
- Gefiltert wird **in Dart, nicht in SQL**: SQLites `LIKE` und `LOWER()` sind ASCII-only —
  `LOWER('Über')` bleibt `Über`. Bei deutschen Texten ist das kein Randfall.
- Trefferkarte mit Datum, Uhrzeit und einem Ausschnitt **um die Fundstelle**; Tinten-Treffer
  sind als „erkannter Text" markiert. Ein Treffer öffnet den Eintrag.
- Ab zwei Zeichen, 250 ms Verzögerung. Suche über Aufgaben, Tagesinfo und Termine ist 🟢.

### 8. Wochenauswertung ✅ *(neu gegenüber v3.0)*
- Fasst eine **Kalenderwoche (Mo–So)** aus Einträgen, Aufgaben, Tagesinfos und Terminen zusammen
  und schickt sie als Kontext an Claude.
- **Zeitfenster:** ab **Freitag 12:00** die laufende Woche, davor die vorige. Dazu Pfeile zum
  wochenweisen Blättern. Bei laufender Woche endet das Fenster **heute** — Samstag und Sonntag
  sind noch nicht passiert.
- **Tag-Ausschluss (Feld „Nicht Auswerten") ✅ *(E-02, gebaut in Session 64 am 9.9.2026, feat `f9397fb`, Weg B)*:**
  Standardmäßig fließen **alle** Tags in die Auswertung. Ein Feld **„Nicht Auswerten"** nimmt die
  auszunehmenden Tags auf. Der Filter greift auf **Tag-Ebene**: ein Eintrag, eine Aufgabe oder ein Termin bleibt im Material,
  solange er noch **mindestens einen nicht-ausgeschlossenen Tag** trägt (ein **tag-loser** Eintrag
  ist nie betroffen); er fällt nur heraus, wenn **alle** seine Tags ausgeschlossen sind. Die
  Ausschlussliste ist eine **globale, persistente Einstellung** — bei jeder neuen Woche im Feld
  **vorbefüllt** („aus der Vorwoche gezogen") und beim Ändern zurückgeschrieben. Kein
  Prompt-/Schema-Zwang; die genaue Ablage der Liste (eigene Settings-Zeile vs. vorhandener
  Settings-Mechanismus) ist als `shared_preferences`-Eintrag gebaut (Schlüssel `week_review_excluded_tags`, kein Schema-Eingriff, reversibel). Ausgeschlossene Tags fallen zusätzlich aus den Zeilen-Suffixen und aus „Tags dieser Woche".
- **Gliederung des Ergebnisses ✅ *(Session 70, feat `87f99b1`)*:** Kopfzeile KW und Zeitraum,
  dann **ein Block pro Tag** (häufigster zuerst) mit höchstens drei Zeilen — Stand · Erledigt ·
  Offen. Mehr als drei erledigte Aufgaben mit Anzahl zusammengefasst, offene einzeln im Wortlaut.
  Nicht Getaggtes im Block „Ohne Tag“. Am Ende nur Termine/Fristen, die mit Datum im Material
  stehen. Reiner Text, kein Markdown, `#` nur im Tag-Namen.
- **Harte Regeln:** Jede Information genau einmal. Nur was dasteht — keine Deutung, keine
  Ursachenvermutung, keine Bewertung, keine Vorschläge, keine Aussagen über die Woche als Ganzes.
  Ein Thema ohne erledigte Aufgabe gilt als offen und wird nicht kommentiert. Leere Tage entfallen.
- **Thinking aus** (Session 70) — Verdichtung nach festen Regeln; mit Thinking lief eine volle
  Woche ins Token-Limit, bevor Text kam.
- Landeplatz: erst Anzeige-Screen, dann **Übernahme per Knopf** als Eintrag mit `#Wochenauswertung`.
  **Zieltag ✅ *(E-07, Session 71, feat `d557619`)*:** Der Eintrag steht **immer am Montag nach der
  ausgewerteten Woche** — als datierter Eintrag über den **Anzeige-Tag** (`display_day`). Liegt der
  Montag in der Zukunft (ab Freitag 12:00 erstellt), wartet er still bis dahin; liegt er zurück
  (unter der Woche erstellt, zurückgeblättert), steht er unter diesem vergangenen Tag; ist er
  heute, wird es ein gewöhnlicher Eintrag. Weicht der Zieltag von heute ab, meldet ein kurzer
  Hinweis, wo die Auswertung steht.
- **`#Wochenauswertung` fest ausgeschlossen ✅ *(Session 71)*:** Objekte mit diesem Tag fallen immer
  aus dem Material, auch mit weiteren Tags — eine Auswertung ist nie Material für die nächste.
- **Mindmap-Darstellung** ist als 🟢 vorgemerkt — jetzt auf den Tag-Blöcken (ein Ast pro Tag)
  statt auf den früheren sechs Überschriften.
- Ein **datierter Eintrag** zählt zur Woche seines **Anzeige-Tags** (nicht der seiner Notiz) —
  dieselbe Zuordnung wie im Journal.

### 9. Perlenkette *(Version 2.0)* ⏳

**Kontext:** Termine zu einem Thema bilden eine Kette. Wird ein Termin verschoben, stellt sich
die Frage: Was liegt zwischen heute und dem neuen Termin, das ich beachten muss?

**Funktionsweise:**
- An einen Tag gebunden — zeigt alle Einträge, Termine und Aufgaben mit diesem Tag in einem
  definierten Zeitraum.
- Auslöser: Termin im Journal als verschoben markiert, oder manueller Button „Perlenkette prüfen".
- Disponere zeigt alle Perlen — vom aktuellen Tag bis zum neuen Termin — chronologisch:
  Journal-Einträge, Kalendertermine, fällige Aufgaben, betreffende Daily-Info-Einträge mit dem Tag.
- Nutzer sieht auf einen Blick Kollisionen, Vorbereitungsschritte, neu zu Bewertendes.

**Abgrenzung:** keine allgemeine Kalenderansicht, keine Aufgabenverwaltung — Überblick im
Kontext einer Entscheidung.

---

## Funktionen

### Handschrift (final) ✅
- **Text-Modus:** FreeScript via natives `EditText` / PlatformView (Hybrid Composition) —
  on-device, offline, Google-frei. Ein natives `EditText` deckt **beide** Eingabearten ab:
  M-Pencil (FreeScript) und Tastatur.
- **Wichtige Unterscheidung:** In normalen Flutter-`TextField`s (z.B. Tagesinfo) kommt die
  Handschrifterkennung von der **aktiven Tastatur** (Gboard-Handschrift), **nicht** von
  FreeScript. FreeScript ist ausschließlich das dedizierte native Feld.
- Flutters eigener Weg (`Scribe` / `stylusHandwritingEnabled`) ist auf dem MatePad **nicht**
  verfügbar — FreeScript meldet sich nicht über die Standard-AOSP-Schnittstelle.
- **Tinten-Modus:** Canvas mit Palm Rejection (`Listener` + `PointerDeviceKind.stylus`),
  Strichdaten serialisiert.
- ML Kit Text Recognition nur für **gedruckten** Text (Dokument-Import).

### Google Calendar-Anbindung ✅
- **Read-only.** Disponere liest und schreibt nichts nach Google zurück.
- **OAuth über AppAuth/PKCE**, ohne Google-Play-Dienste. Refresh-Token im Android Keystore
  (`flutter_secure_storage`), nicht in der DB. Consent-Screen „In Produktion", weil
  `calendar.readonly` ein sensibler Scope ist und Token im Testing-Modus nach 7 Tagen ablaufen.
- **Kalender → Tag-Zuordnung, global einmal** eingerichtet; Termine kommen vor-getaggt ins Journal.
  Auswahl, welche Kalender berücksichtigt werden. Neues Projekt = höchstens eine Zeile.
  Kein Per-Termin-Override in v1.0.
- **Sync:** Vollabruf im rollenden Fenster **−30 / +365 Tage**, `singleEvents=true` (Google
  expandiert Serien — kein RRULE-Motor nötig). Der **Live-Bereich** (Endtag ab heute − 3 Tage)
  wird lokal vollständig ersetzt; Löschungen und Verschiebungen ergeben sich damit von selbst.
  Auslöser: **„Sync jetzt"-Knopf**, kein Hintergrunddienst.
- **Vergangenheit eingefroren** *(Session 72)*: 3 Tage nach dem Termin ist er Journal —
  Änderungen aus Google erreichen ihn nicht mehr, er fällt nicht aus dem Fenster. Nachgetragene
  Termine kommen noch an. Deaktivieren oder Verschwinden eines Kalenders nimmt nur heutige und
  künftige Termine; vergangene bleiben sichtbar. „Vergangenheit nachholen“ ruft einmalig ab
  01.06.2026 ab.
- **Einblendung:** TERMINE-Sektion pro Tag, ganztägige zuerst, mit Zeit und Ort; bei mehrtägigen
  „ab …" / „bis …". Geerbte Tags sind sichtbar.
- `iCalUID` wird als Dedup-Reserve mitgeführt, in v1.0 nicht ausgewertet.

### Claude-Integration ✅ *(Umfang festgelegt)*
**Leitsatz:** *Claude spricht nie ungefragt ins Journal.* Keine Hintergrundverarbeitung, keine
automatischen Tag-Vorschläge, keine stille Anreicherung. Jeder API-Aufruf hat eine Handlung als
Ursache und ein sichtbares Ergebnis als Folge. *(Präzisiert in v6.24: bis E-11 hieß es
„Knopfdruck“ — die Termin-Aufbereitung startet mit „Zu Eintrag machen“ und ist vor dem Speichern
sichtbar und editierbar.)*

**Funktionen in v1.0** *(ursprünglich genau zwei, seit v6.24 drei)*:
1. **Tinten-Auswertung** — ein handschriftlicher Eintrag wird als Bild (schwarz auf weiß,
   lange Kante ≤ 1568 px, aus den Vektordaten gerendert, **unabhängig vom Theme**) an die
   multimodale API geschickt und kommt als Text zurück. Ergebnis landet in **eigenen Spalten**
   `ink_text` / `ink_text_at`, **nicht** in `content`: `content` ist, was der Nutzer geschrieben
   hat; `ink_text`, was die Maschine geraten hat. Die Tinte bleibt unverändert das Original.
2. **Wochenauswertung** — siehe Kernkonzept 8.
3. **Termin-Aufbereitung** *(E-11, v6.24)* — beim „Zu Eintrag machen“ automatisch: Stichpunkte,
   Teilnehmer, Vortermine; Original bleibt einklappbar erhalten. Details im Änderungsblock
   „gegenüber Version 6.23“.

Daraus folgt die **lokale Suche** (Kernkonzept 7) als dritte, netzunabhängige Funktion.

**Randbedingungen:** Öffentliches Repo → kein Schlüssel im Code; jeder trägt seinen eigenen ein
(Einstellungs-Screen, Keystore). Direktaufruf gegen `api.anthropic.com`, kein Proxy — bei einer
Einzelnutzer-App ist der Nutzer der Schlüssel-Eigentümer.

### Editierbarkeit ✅
- Jeder Eintrag + seine Tags jederzeit editierbar — Karte antippen öffnet das vorbefüllte Sheet
  bzw. den Tinten-Editor.
- `timestamp` bleibt beim Bearbeiten erhalten (Eintrag behält seinen Platz auf der Zeitachse).
- Bearbeiten via Tastatur (das native FreeScript-Feld kann derzeit nicht vorbefüllt werden).
- **Anzeige-Day** (datierter Eintrag) im Sheet setz-, änder- und entfernbar; ein entferntes
  Anzeige-Day macht aus dem datierten wieder einen gewöhnlichen Eintrag.

### Text markieren & kopieren ✅ *(E-06, entschieden 24.09.2026, gebaut Session 67, feat `0ac7dab`)*

- Gespeicherter Text ist **überall** markierbar: lange drücken → Auswahlgriffe → Kopieren
  (Standard-Android-Auswahl, Ausschnitte statt ganzer Einträge).
- Gilt für Journal (Einträge, Tagesinfo, Aufgaben- und Termintexte, Heute-Panel), Tag-Ansicht,
  Suchergebnisse, Aufgabenliste, Wochenauswertung. Nicht für Strichbilder und Bilder.
- **Lange drücken ist damit einheitlich die Markier-Geste.** Die bisherigen Long-Press-Menüs
  (Aktionsblatt am Eintrag, Brücke an Aufgaben- und Terminkarte) öffnen sich über ein **⋮-Symbol**
  an der Karte; ihr Inhalt bleibt unverändert.
- Antippen, Vorschau-Quadrat und Abhaken bleiben wie gehabt. Kein Schema-Eingriff.
- **Umsetzung:** bildschirmweite `SelectionArea` je Screen (Auswahl auch über Kartengrenzen);
  gemeinsames ⋮-Widget `card_menu_button.dart`, nur dort, wo vorher lange drücken wirkte (auch an
  den offenen Aufgaben der Aufgabenübersicht). Eintragskarten immer volle Breite.

### Entwurf sichern ✅ *(E-05, entschieden und gebaut Session 68, feat `5783e20`)*

- Tipptext im **„Neuer Eintrag“-Sheet** und in der **Brücke Termin → Eintrag** wird laufend als
  Entwurf gesichert — auch wenn Android die App im Hintergrund beendet.
- Beim nächsten Öffnen ist der Entwurf vorbelegt, mit Hinweis „Entwurf von … wiederhergestellt ·
  Verwerfen“. Der Brücken-Entwurf kommt nur beim selben Termin zurück.
- Wegwischen, Zurück oder Stift-Knopf behalten den Entwurf; **Speichern** oder **Verwerfen**
  löschen ihn.
- Gesichert: eigener Text und Tags. Nicht: Bild, Anzeige-Tag, Termintext. „Eintrag bearbeiten“ und
  Teilen-Landeblatt ohne Entwurf.
- **Umsetzung:** `draft_store.dart` (zwei `shared_preferences`-Slots, entprelltes Schreiben, Flush
  bei Lebenszyklus-Wechsel), Hinweis-Widget `draft_hint.dart`. Kein Schema-Eingriff.

### Datierter Eintrag ✅ *(neu gegenüber v6.2, Session 51)*
- Ein Eintrag kann ein **optionales Anzeige-Day** tragen (Schema v8, Spalte `display_day`).
  Er surft **nur an diesem Tag** im Journal auf und wartet bis dahin still (nicht am Erstelltag).
- **Kein Abhaken, keine Checkbox** — er ist kein Aufgabentyp, sondern vorbereiteter Inhalt
  (Text, Bild, Tinte) für einen bestimmten Tag (Rezept-Fall).
- **Ein Ort der Zuordnung:** Journal (heute / vergangene Tage), Tag-Ansicht und Wochenauswertung
  ordnen einen Eintrag über seinen Anzeige-Tag zu, falls gesetzt, sonst über den Zeitstempel-Tag
  — so liegt er überall an genau einem Tag.
- **Bedienung:** Datumswähler im Eintrags-Sheet („Für einen Tag vormerken"); ein leises
  Kalender-Icon kennzeichnet einen vorgemerkten Eintrag in der Karte. Die angezeigte Uhrzeit
  bleibt die Notiz-Uhrzeit.

### Bild als Eintragsinhalt ✅ *(Feature 1 „Teilen & Bilder", Sessions 43–47)*
- Bild-Attachment am Eintrag neben Text und Tinte; Bild-Bytes im App-privaten Speicher, Pfad in
  der DB (Schema v7). Auswahl über `image_picker` (Galerie/Kamera, AOSP-Intents).
- **Anzeige als kleines Vorschau-Quadrat** in der Eintragskarte — eine kompakte, quadratische
  Miniatur, die das **Motiv** zeigt (kein großes Bild über die volle Kartenbreite und kein
  generisches Symbol-Icon). **Vollbild beim Antippen** (bestehender Viewer). **Gilt gleich in
  Journal-Tagesansicht und Tag-Ansicht.** *(Entschieden v6.7, 21.08.2026 — Ideen-Eingang E-01;
  umgesetzt Session 56, 23.08.2026, als geteiltes Widget `entry_image_thumb.dart`. Ersetzt die
  frühere „Thumbnail, dabei in der Journal-Ansicht volle Breite"-Darstellung. Reversible Details:
  Kantenlänge ~72 px, `BoxFit.cover` zentriert. Reine Anzeige-Änderung, kein Schema-Eingriff.)*

### Tag-Ansicht ✅ *(neu gegenüber v4.0)*
- Eigener Screen (`tag_view_screen.dart`): **alles zu einem `#Tag` über alle Tage**. Kopf =
  `#Tag` groß im Akzentblau + Zählzeile („N Einträge · M Aufgaben · …", nur nicht-leere Typen).
- Inhalt **nach Kalendertag gruppiert, neu nach alt**; je Tag die Reihenfolge TAGESINFO →
  TERMINE → AUFGABEN → Einträge, Aufgaben ohne Fälligkeit in einer Gruppe „Ohne Datum" am Ende.
  Der heutige Tag ist als „HEUTE" ausgezeichnet. Ein datierter Eintrag steht unter seinem
  Anzeige-Tag.
- **Reine Lese-Ansicht** — kein Bearbeiten, kein Abhaken; das lebt weiter im Journal. Direkte
  Interaktion kann später nachziehen.
- **Quervernetzung:** die übrigen Tags jedes Elements stehen als antippbare Chips darunter →
  Sprung in die jeweilige Tag-Ansicht (Perlenkette im Kleinen).
- **Erreichbar** über jeden `#Tag`-Chip im Journal.
- **Tagesinfo per Inline-`#Tag`:** eine `DailyInfo` hat kein Tag-Feld; sie taucht über das
  Inline-`#Tag` im Text auf (voller Token, `#Urlaub` trifft nicht `#Urlaubsplanung`) — ohne
  Schema-Eingriff.
- **Bild-Miniatur:** Bild-Attachments werden als kleines Vorschau-Quadrat gezeigt (dieselbe
  kompakte Quadrat-Form wie im Journal, v6.7), Vollbild beim Antippen.

### Theme ✅ *(umgesetzt, über alle Screens ausgerollt)*
- **Ein einziges helles Theme. Kein Dunkelmodus in v1.0.** Der bisherige Default (dunkel mit
  kühlen Blautönen) entfällt. Journal in Session 29, die übrigen fünf Screens in Session 39.
  Zentrale Farbquelle: `lib/theme/app_colors.dart` (`buildLightTheme()`), Akzentblau `#185FA5`.
- Vorlage: Logseq auf dem MatePad — fast weißer Grund, fast schwarzer Text, **eine** gedämpfte
  Akzentfarbe ausschließlich für Tags und Antippbares, Hierarchie über Größe und Gewicht statt
  über Farbe, keine Karten mit Rahmen und Schatten, Trennung über Weißraum und feine Linien.
- **Begründung:** Handschrift ist dunkler Strich auf hellem Grund. Hell auf dunkel wirkt bei
  Handschrift wie Kreide auf Tafel, nie wie Notizbuch. Das löst den seit Monaten mitlaufenden
  Konflikt zwischen Theme und Tinten-Modus.
- Kein reines `#FFFFFF` / `#000000` (flimmert auf dem MatePad-Display); Tinte in dunklem
  Anthrazit, nicht Schwarz.
- Ein Dunkelmodus lässt sich jederzeit nachrüsten.

### Teilen & Bilder ✅ *(`#Disponere-Versio`, gebaut Sessions 43–47)*

Drei zusammenhängende Anforderungen, aus Disponere selbst über `#Disponere-Versio` gemeldet
(01.08.2026). Umsetzung **Feature-weise in dieser Reihenfolge** (1 ist Fundament für die
Bild-Wege in 2 und 3). Alles **reines AOSP-Android, GMS-frei** — läuft auf dem HMS-MatePad
ohne Google-Dienst; on-device-Test auf dem MatePad wegen HarmonyOS-Eigenheiten im Teilen-Dialog
zwingend.

1. **Bilder in Disponere ablegen.** Neuer Eintragsinhalt neben Text und Tinte. Bild-Bytes in
   den App-privaten Speicher kopieren (überlebt dort), Pfad in der DB referenzieren →
   **Schema-Migration v6 → v7** (Anhang-Tabelle bzw. -Spalte). Bildauswahl über `image_picker`
   (Galerie/Kamera, AOSP-Intents). Anzeige als **kleines Vorschau-Quadrat** in der Eintragskarte
   (kompakte quadratische Miniatur — kein großes Bild, kein generisches Icon), **Vollbild beim
   Antippen**; gilt in Journal- und Tag-Ansicht gleich (v6.7). Fundament für die Bild-Wege in
   2 und 3.

2. **Disponere als Empfangsziel beim Teilen.** `<intent-filter>` mit `ACTION_SEND` im
   `AndroidManifest.xml` → Disponere erscheint im System-Teilen-Dialog. Das Geteilte landet als
   Eintrag **im Journal des aktuellen Tages**. Empfangsweg: **natives MethodChannel in
   `MainActivity`** (`getIntent()` / `onNewIntent()`), **nicht** das Plugin
   `receive_sharing_intent` — robuster auf HMS, in derselben Werkzeuglinie wie
   FreeScript-PlatformView und AppAuth. Zwei Fälle: Kaltstart per Teilen und laufende App.
   Geteilter Text/URL → Texteintrag; geteiltes Bild → nutzt Feature 1. Kleines Landeblatt
   (Inhalt zeigen, Tags ergänzen, speichern) vorgesehen.

3. **Aus Disponere heraus teilen.** Teilen-Einstieg am Eintrag (Icon / Long-Press), sendet den
   System-Teilen-Intent via `share_plus` (AOSP, GMS-frei). Texteintrag → Text; **Tinteneintrag
   → PNG** über den vorhandenen `ink_renderer.dart` (Schwarz-auf-weiß-Render, schon für die
   Claude-Auswertung gebaut, direkt wiederverwendbar); Bildeintrag → Datei. Text/Tinte sind
   unabhängig von Feature 1.

**Aufwand (grob):** Feature 1 eine volle Session (größtes, Schema-Migration), Feature 2 ~eine
Session (Text/URL; Bilder danach klein), Feature 3 halbe bis eine Session (leichtestes).
Gesamt rund 3–4 fokussierte Sessions je nach Politur und HMS-Teilen-Dialog-Iteration.

**Nachzug Kalendertermine** ✅ *(E-04, Session 69, feat `4c475b3`)*. Ein geteilter Termin
(`text/calendar`, `text/x-vcalendar`, `application/ics` — meist als Datei, z.B. aus OneCalendar)
landet wie geteilter Text im Import-Feld eines Eintrags am heutigen Tag, aufbereitet als Titel,
Datum/Uhrzeit, Ort und Beschreibung. Beide Empfangsfälle (Kaltstart, laufende App) legen geteilten
Text ins Import-Feld.


### Dokument-Import ⏳ 🟢
- Pro Import entscheidet der Nutzer: **als Text** (Journal-Eintrag + Inhalt auf Tag-Seite) oder
  **als Dokument** (Datei als Anhang an einen Tag).
- Quellen: Plaud Note Pro Transkripte (PDF / Text); Dateiname als Vorschlag für den ersten Tag.
- **Plaud ist ein Datenweg, kein KI-Weg.** Plaud liefert bereits ein ausgewertetes Dokument;
  es erneut durch die API zu schicken hieße, zweimal für dieselbe Arbeit zu zahlen. ToDos
  übernimmt der Nutzer selbst ins Journal — das ist der Moment, in dem das Transkript
  tatsächlich gelesen und bewertet wird.
- Gelesen wird über den Android-Dateidialog aus einem festen lokalen Ordner. Exportiert Plaud
  echten Text statt eines gescannten PDFs, wird **kein ML Kit** gebraucht.

### Backup ⏳ 🟢
- Export / Import (lokale DB + Tinten-Assets), Nutzer legt das Archiv selbst ab (z.B. pCloud).
- Echtes Cloud-Sync bleibt in v1.0 bewusst draußen.

---

## Schnittstellen & Abhängigkeiten

Drei Kategorien — analog zum Basketball-Prinzip:

| Kategorie | Bedeutung | Analogie |
|---|---|---|
| 🔴 **Blocker** | Ohne das läuft die App nicht | Kein Ball — kein Spiel |
| 🟡 **Core** | Ohne das fehlt der eigentliche Mehrwert | Kann nicht werfen — kein richtiges Spiel |
| 🟢 **Enhancement** | Verbessert das Erlebnis, App läuft auch ohne | Falsche Klamotten — läuft trotzdem |

Status: ✅ gebaut · 🔧 in Arbeit · ⏳ geplant

### Fundament (technisch)

| Abhängigkeit | Kategorie | Status |
|---|---|---|
| Flutter läuft auf MatePad | 🔴 Blocker | ✅ |
| Daily Journal funktioniert | 🔴 Blocker | ✅ |
| Tag-System funktioniert | 🔴 Blocker | ✅ |
| Datenpersistenz | 🔴 Blocker | ✅ SQLite, Schema v9 |
| Handschrift Text-Modus (FreeScript) | 🟡 Core | ✅ |
| Google Calendar-Anbindung | 🟡 Core | ✅ |
| Anthropic API-Zugang | 🟡 Core | ✅ API läuft, abgenommen (Session 38) |

### Features

| Feature | Kategorie | Status |
|---|---|---|
| Tastatureingabe (Journaleinträge) | 🔴 Blocker | ✅ |
| Handschrift Text-Modus (FreeScript) | 🟡 Core | ✅ |
| Handschrift Tinten-Modus (Canvas / Striche) | 🟡 Core | ✅ |
| Mehrfach-Tags pro Eintrag | 🟡 Core | ✅ |
| Tag-Register / Normalisierung | 🟡 Core | ✅ |
| Editierbarkeit von Einträgen + Tags | 🟡 Core | ✅ |
| Daily Info (Tagesinfo) | 🟡 Core | ✅ |
| Aufgaben-Management | 🟡 Core | ✅ |
| Kalendertermine im Journal (Heute-Panel / Tagesblock) | 🟡 Core | ✅ |
| Tinten-Auswertung durch Claude | 🟡 Core | ✅ abgenommen (Session 38) |
| Wochenauswertung | 🟡 Core | ✅ abgenommen (Session 38) |
| Suche (`content` + `ink_text`) | 🟡 Core | ✅ abgenommen (Session 38) |
| Tag-Ansicht (alles zu einem Tag) | 🟡 Core | ✅ |
| Theme (hell, dezent) | 🟡 Core | ✅ |
| Tag-Autocomplete („Meintest du …?") | 🟢 Enhancement | ✅ |
| Tag-Verwaltung / Umbenennen | 🟢 Enhancement | ✅ |
| Dokument-Import | 🟢 Enhancement | ⏳ |
| Backup / Export | 🟢 Enhancement | ⏳ |
| Bild als Eintragsinhalt (Anhang, Schema v7) | 🟡 Core | ✅ Sessions 43–47 |
| Bild-Anzeige als kleines Vorschau-Quadrat (Journal + Tag-Ansicht, Vollbild beim Antippen) | 🟢 Enhancement | ✅ Session 56 (E-01) — geteiltes Widget `entry_image_thumb.dart`, ~72 px, kein Schema |
| Wochenauswertung: Tag-Ausschluss (Feld „Nicht Auswerten", globale Liste, Filter auf Tag-Ebene über Einträge, Aufgaben, Termine) | 🟢 Enhancement | ✅ Session 64 (E-02) — Weg B; `shared_preferences`, kein Schema; feat `f9397fb` |
| Text überall markier- und kopierbar (lange drücken markiert; Aktionsmenüs hinter ⋮) | 🟡 Core | ✅ Session 67 (E-06) — Weg 2, `SelectionArea` je Screen, ⋮-Widget, kein Schema; feat `0ac7dab` |
| Entwurf sichern in „Neuer Eintrag“ und Termin → Eintrag (Hinweis mit Verwerfen) | 🟡 Core | ✅ Session 68 (E-05) — `shared_preferences`, zwei Slots, kein Schema; feat `5783e20` |
| Datierter Eintrag (Inhalt/Bild surft an gewähltem Tag auf, kein Abhaken) | 🟡 Core | ✅ Session 51, Schema v8, nur am gewählten Tag |
| Brücke Eintrag ↔ Aufgabe (aus Eintrag Aufgabe / aus Aufgabe datierter Eintrag, Tag-Vererbung) | 🟡 Core | ✅ Session 53 — ⋮ an der Aufgabenkarte bzw. Aktionsblatt am Eintrag (bis Session 67 Long-Press), winziges Sheet, kein Schema-Umbau |
| Brücke Termin → Eintrag (drittes Bein; ⋮ an der Terminkarte, bis Session 67 Long-Press; Titel + Beschreibung, `display_day` = Termintag, Tag-Vererbung) | 🟡 Core | ✅ Session 60 — gebaut; Schema v9 (`calendar_events.description` ergänzt, Sync liest sie mit) |
| Teilen: Disponere als Empfangsziel (`ACTION_SEND`, natives MethodChannel) | 🟢 Enhancement | ✅ Sessions 43–47 |
| Teilen: aus Disponere heraus (`share_plus`) | 🟢 Enhancement | ✅ Sessions 43–47 |
| Teilen: Kalendertermin empfangen (`text/calendar` / `.ics`, z.B. OneCalendar → Import-Feld) | 🟢 Enhancement | ✅ Session 69 (E-04) — eigener ICS-Leser, kein Paket, kein Schema; feat `4c475b3` |
| Wochenauswertung: Gliederung nach Tag, jede Information einmal, ohne Deutung/Vorschläge, Thinking aus | 🟡 Core | ✅ Session 70 — nur Prompt + Service, kein Schema; feat `87f99b1` |
| Wochenauswertung: Eintrag am Montag der Folgewoche (E-07), `#Wochenauswertung` fest ausgeschlossen | 🟢 Enhancement | ✅ Session 71 — über `display_day`, kein Schema; feat `d557619` |
| Kalender: Vergangenheit eingefroren (Karenz 3 Tage), Deaktivieren/Verschwinden behält Historie, Nachholen ab 01.06.2026 | 🟡 Core | ✅ Session 72 — kein Schema; feat `93ea520` |
| Termine thematisch taggen (Regeln pro Kalender) + Dublette bei übernommenen Terminen (E-08) | 🟡 Core | ⏳ offen, Schema v11 |
| Zu einem bestimmten Tag springen (E-09) | 🟢 Enhancement | ⏳ |
| Überfällige Aufgaben oben im Journal (zuerst, rotes Kästchen, „seit TT.MM.“) (E-10) | 🟡 Core | ✅ Session 73 — kein Schema; feat `fb0854c` |
| Termin → Eintrag automatisch aufbereitet (Stichpunkte, Teilnehmer live, Vortermine; Original einklappbar; Cache pro Termin) (E-11) | 🟡 Core | ✅ Session 73 — kein Schema; feat `fb0854c` |
| Mindmap-Darstellung der Wochenauswertung (Tag-Blöcke als Äste) | 🟢 Enhancement | ⏳ |

*Entfallen gegenüber v2.0: Stempel-Tool (aus v1.0 gestrichen — räumliche Idee lebt als
v2-Feature „Bereiche in Handschrift markieren").*


### Perlenkette (Version 2.0)

| Teilfunktion | Kategorie | Status |
|---|---|---|
| Tag-System | 🔴 Blocker | ✅ vorhanden |
| Google Calendar-Integration | 🔴 Blocker | ✅ vorhanden |
| Vorwärts-Zeitraum (heute → Zieltermin) | 🟡 Core | ⏳ |
| Rückwärts-Zeitraum (Kontext davor) | 🟡 Core | ⏳ |
| Manueller Button („Perlenkette prüfen") | 🟡 Core | ⏳ |
| Claude erkennt Terminverschiebung automatisch | 🟢 Enhancement | ⏳ |
| Visuelle Zeitlinie (Perlen-UI) | 🟢 Enhancement | ⏳ |
| Tap auf Perle öffnet Journal-Tag | 🟢 Enhancement | ⏳ |

*Beide 🔴-Blocker der Perlenkette stehen inzwischen — das Fundament für v2.0 ist gelegt.*

---

## Bewusst nicht in Version 1.0

- Graph-Ansicht (à la Logseq) — spätere Version
- Weitere Kalender-Systeme außer Google Calendar (außer als ICS-Bridge)
- Cloud-Sync · Desktop-Version
- Perlenkette *(Version 2.0)*
- **Stempel-Tool** — gestrichen; Idee lebt als v2-Feature „Bereiche in Handschrift markieren"
- **Lokale Volltextsuche von Tinte** (ohne vorherige Auswertung) — keine On-Device-Engine
- **Dunkelmodus** — ein Theme statt zwei
- Kalender: **Write-back nach Google** · Auto-Hintergrund-Sync · Per-Termin-Tag-Override ·
  mehrere Google-Konten · RRULE-Bearbeitung
- Claude: automatische Tag-Vorschläge · Hintergrund- oder Stapelauswertung ·
  Korrigierbarkeit von `ink_text` · **Chat mit dem eigenen Journal** · Auswertung frei
  wählbarer Zeiträume
- Suche: über Aufgaben, Tagesinfo und Termine · Trefferhervorhebung, Ranking, Tag-Filter

---

## Offene Punkte

| Punkt | Beschreibung |
|---|---|
| Erkennungsqualität Handschrift | Bei der Abnahme (Session 38) auf Anhieb makellos, kein Nachjustieren nötig. Falls sie später enttäuscht, in dieser Reihenfolge: Strichbreite, Auflösung, Wiedereinschalten von Thinking. |
| `stop_reason: max_tokens` | Bei sehr langer Handschrift theoretisch abgeschnittener Text ohne Warnung — behandelt (sichtbarer Hinweis am Ende, Session 48). |
| Lokale Tinten-Volltextsuche | Ohne vorherige Claude-Auswertung nicht möglich — keine On-Device-Handschrift-OCR. |
| Zeitzonen-Preis der Tages-Keys | Kalendertermine liegen als lokale Tages-Keys in der DB. Ein Zeitzonenwechsel macht sie falsch; Korrektur ist ein Druck auf „Sync jetzt". Reversibel geflaggt. |
| Perlenkette — Datenmodell | Eigener Index über tag-verknüpfte Einträge, oder Laufzeit-Abfrage über Journal + Calendar + Aufgaben? |
| Tags der Wochenauswertung | Beim Übernehmen nur `#Wochenauswertung`, oder zusätzlich die Tags der Woche? Letzteres ließe sie unter jedem berührten Projekt auftauchen — nah am Kern der App. Journal-Arbeit, nicht Prompt-Arbeit. |
| Plaud-Ordner auf dem MatePad | Fester lokaler Ordner für den Dokument-Import noch festzulegen. |
| „Thema erledigt“-Signal | Die Wochenauswertung erkennt Abschluss nur an erledigten Aufgaben. Reicht das nicht, kommt eine Markierung in der App — kein schärferer Prompt. Zurückgestellt (Session 70). |
| Kalender nicht mehr in Google | Ein verschwundener Kalender mit Historie bleibt als deaktivierte Quelle stehen und lässt sich wieder einschalten (der Sync meldet dann einen Fehler). Saubere Markierung „nicht mehr in Google“ braucht eine Schema-Spalte — mit E-08 (v11) mitnehmen. |
| Überschrift „HEUTE FÄLLIG“ | Seit E-10 stehen auch überfällige Aufgaben im Block. Umbenennen in „FÄLLIG“? Kleinkram. |
| Termin-Aufbereitung veraltet | Der Cache hat keinen Ablauf: Ändert sich ein Termin in Google nach der ersten Aufbereitung, bleibt die alte. Ggf. Knopf „neu aufbereiten“. |
| Kundeninhalte an die Claude-API | E-11 läuft für alle Kalender, also auch für Arbeitstermine. Bewusst so entschieden (Steffen, 30.11.2026); Vorgaben von Kunde/Qubes zu KI-Diensten gelten. |
| E-08 — vor dem Bau zu klären | Wie verlässlich steht das Thema im Termintitel (feste Handvoll wie Comos, eSales)? Soll ein übernommener Termin ausgeblendet werden oder sichtbar bleiben? |

---

## v2-Ausblick

- **Bereiche in der Handschrift markieren** und gezielt einen Zusatz-Tag nur diesem Bereich
  zuordnen — elegante Wiedergeburt der Stempel-Idee, passt zur ursprünglichen Vision
  (Zeile / Satz / Absatz mehreren Tags zuordnen)
- **Perlenkette** (Konzept siehe oben)
- **Dunkelmodus** als zweites Theme
- **Chat mit dem eigenen Journal** — reizvoll, aber ein eigenes Konzept
- **Automatische Zustellung der Wochenauswertung** — an Cloud-Sync gekoppelt

---

*Disponere — „anordnen, einteilen, in Ordnung bringen"*
