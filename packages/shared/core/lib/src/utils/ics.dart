import 'dart:convert';

/// iCalendar (RFC 5545) formatting shared by the events export and the
/// holiday feeds.
abstract final class Ics {
  static String _two(int n) => n.toString().padLeft(2, '0');

  /// A date value: `20261024`.
  static String date(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}${_two(d.month)}${_two(d.day)}';

  /// A floating local time: `20261024T093000`.
  static String local(DateTime d) =>
      '${date(d)}T${_two(d.hour)}${_two(d.minute)}00';

  /// A UTC time: `20261024T030000Z`.
  static String utc(DateTime d) {
    final u = d.toUtc();
    return '${date(u)}T${_two(u.hour)}${_two(u.minute)}${_two(u.second)}Z';
  }

  /// A text property, escaped as RFC 5545 asks.
  static String text(String name, String value) =>
      '$name:${value.replaceAll(r'\', r'\\').replaceAll(';', r'\;').replaceAll(',', r'\,').replaceAll(RegExp(r'\r?\n'), r'\n')}';

  /// Lines longer than 75 bytes continue on the next line after a space,
  /// never splitting a character.
  static String fold(String line) {
    final bytes = utf8.encode(line);
    if (bytes.length <= 75) return line;
    final parts = <String>[];
    var current = StringBuffer();
    var size = 0;
    for (final rune in line.runes) {
      final char = String.fromCharCode(rune);
      final n = utf8.encode(char).length;
      if (size + n > (parts.isEmpty ? 75 : 74)) {
        parts.add(current.toString());
        current = StringBuffer();
        size = 0;
      }
      current.write(char);
      size += n;
    }
    parts.add(current.toString());
    return parts.join('\r\n ');
  }

  /// [lines] as a file: folded, CRLF line ends.
  static String document(List<String> lines) =>
      '${lines.map(fold).join('\r\n')}\r\n';
}
