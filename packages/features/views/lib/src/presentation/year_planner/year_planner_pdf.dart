import 'dart:typed_data';

import 'package:flutter/foundation.dart' show compute, kIsWeb;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:shared_core/shared_core.dart';

import 'year_planner_sheet.dart';

/// Print resolution of the planner page. The page is one image, so Myanmar
/// text keeps Flutter's shaping (the `pdf` package can't shape it).
const plannerDpi = 300;

/// A one-page PDF of [year]'s planner from [png], the page painted at
/// [plannerDpi] on [paper].
Future<DeliveredFile> yearPlannerPdf(
  Uint8List png, {
  required int year,
  required PlannerPaper paper,
  required bool landscape,
}) async {
  final size = paper.size(landscape: landscape);
  final job = (png, size.width, size.height);
  // Encoding a 300 dpi page takes a moment: off the UI isolate where
  // there is one.
  final bytes = kIsWeb
      ? await buildPlannerPdf(job)
      : await compute(buildPlannerPdf, job);
  return DeliveredFile(
    name: 'myanmar-calendar-$year.pdf',
    mimeType: 'application/pdf',
    bytes: bytes,
  );
}

/// [job]'s PNG filling one page of its width and height in points.
Future<Uint8List> buildPlannerPdf((Uint8List, double, double) job) async {
  final (png, width, height) = job;
  final document = pw.Document(
    title: 'Myanmar Calendar',
    creator: 'Myanmar Calendar',
  );
  final image = pw.MemoryImage(png);
  document.addPage(
    pw.Page(
      pageFormat: PdfPageFormat(width, height, marginAll: 0),
      margin: pw.EdgeInsets.zero,
      build: (_) => pw.Image(image, fit: pw.BoxFit.fill),
    ),
  );
  return document.save();
}
