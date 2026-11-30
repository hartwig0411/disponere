import 'package:shared_preferences/shared_preferences.dart';

import '../models/calendar_event.dart';
import 'claude_service.dart';
import 'google_auth_service.dart';
import 'google_calendar_service.dart';

/// Aufbereitung eines Kalendertermins beim „Zu Eintrag machen" (E-11,
/// Steffen 30.11.2026).
///
/// Läuft **automatisch** beim Öffnen des Brücken-Sheets, für alle Kalender:
///  1. Teilnehmer live bei Google holen (schlägt das fehl, geht es ohne).
///  2. Titel, Datum, Teilnehmer und Beschreibung an Claude schicken
///     ([ClaudeService.digestEvent]).
///  3. Ergebnis **pro Termin** zwischenspeichern (shared_preferences), damit
///     erneutes Öffnen keinen zweiten API-Aufruf kostet.
///
/// Das Original geht nicht verloren: Es wird hinter [originalMarker] an den
/// gespeicherten Import-Text gehängt; die Eintragskarte klappt es ein.
class EventDigest {
  const EventDigest._();

  /// Trennzeile zwischen Aufbereitung und Originaltext im `import_body`.
  /// Bewusst sichtbarer Klartext: bleibt auch ohne App lesbar und durchsuchbar.
  static const String originalMarker = '──── Original ────';

  static const String _cachePrefix = 'event_digest:';

  /// Cache-Schlüssel: Kalender + Termin + Tag (wie beim Brücken-Entwurf).
  static String cacheKey(CalendarEvent event) =>
      '$_cachePrefix${event.calendarId}|${event.eventId}|${event.startDay}';

  /// Liefert die Aufbereitung, aus dem Cache oder frisch. Wirft
  /// [ClaudeException], wenn Claude nicht erreichbar ist oder kein Schlüssel
  /// hinterlegt ist — der Aufrufer bleibt dann beim Originaltext.
  static Future<String> prepare(CalendarEvent event, DateTime day) async {
    final prefs = await SharedPreferences.getInstance();
    final key = cacheKey(event);
    final cached = prefs.getString(key);
    if (cached != null && cached.trim().isNotEmpty) return cached;

    var attendees = const <String>[];
    try {
      attendees = await GoogleCalendarService(GoogleAuthService())
          .fetchAttendees(event.calendarId, event.eventId)
          .timeout(const Duration(seconds: 15));
    } catch (_) {
      // Ohne Netz/Anmeldung: Claude sucht die Teilnehmer dann im Text.
    }

    final input = StringBuffer()
      ..writeln('Titel: ${event.summary.trim()}')
      ..writeln('Datum: ${_dmy(day)}');
    if (attendees.isNotEmpty) {
      input.writeln('Teilnehmerliste:');
      for (final a in attendees) {
        input.writeln('- $a');
      }
    }
    final desc = event.description?.trim() ?? '';
    if (desc.isNotEmpty) {
      input
        ..writeln()
        ..writeln('Beschreibung:')
        ..writeln(desc);
    }

    final result = (await ClaudeService().digestEvent(input.toString())).trim();
    if (result.isNotEmpty) await prefs.setString(key, result);
    return result;
  }

  /// Baut den zu speichernden Import-Text: Aufbereitung, Trennzeile, Original.
  static String combine(String digest, String original) {
    final d = digest.trim();
    final o = original.trim();
    if (o.isEmpty) return d;
    if (d.isEmpty) return o;
    return '$d\n\n$originalMarker\n$o';
  }

  /// Zerlegt einen gespeicherten Import-Text. `original` ist `null`, wenn es
  /// keine Trennzeile gibt (ältere oder nicht aufbereitete Einträge).
  static ({String head, String? original}) split(String importBody) {
    final i = importBody.indexOf(originalMarker);
    if (i < 0) return (head: importBody, original: null);
    final head = importBody.substring(0, i).trimRight();
    final original =
        importBody.substring(i + originalMarker.length).trim();
    return (head: head, original: original.isEmpty ? null : original);
  }

  static String _dmy(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
}
