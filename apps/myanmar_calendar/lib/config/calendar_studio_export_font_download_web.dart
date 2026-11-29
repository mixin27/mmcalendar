import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

final _fonts = <String, Future<Uint8List?>>{};

/// Fetches a generated export font from this site (`/export-fonts/`); the
/// browser's cache keeps it after the first export.
Future<Uint8List?> downloadCalendarStudioExportFont(String fileName) =>
    _fonts.putIfAbsent(fileName, () async {
      try {
        final response = await web.window
            .fetch(Uri.base.resolve('/export-fonts/$fileName').toString().toJS)
            .toDart;
        // A missing file comes back as the app's index.html with a 200
        // (the host sends every unknown path to the app), so check the type.
        final type = response.headers.get('content-type') ?? '';
        if (!response.ok || type.startsWith('text/html')) return null;
        final buffer = await response.arrayBuffer().toDart;
        return buffer.toDart.asUint8List();
      } catch (_) {
        return null;
      }
    });
