import 'dart:typed_data';

/// Where a made file goes.
enum FileDestination {
  /// A save dialog (a download on web).
  save,

  /// The share sheet.
  share,

  /// The print dialog; PDFs only.
  print,
}

/// A file the app made, such as an exported PDF.
class DeliveredFile {
  const DeliveredFile({
    required this.name,
    required this.mimeType,
    required this.bytes,
  });

  final String name;
  final String mimeType;
  final Uint8List bytes;

  bool get isPdf => mimeType == 'application/pdf';
}

/// Saves, shares or prints files made by features (Calendar Studio, the
/// year planner), so features don't each depend on the file picker, the
/// share sheet and the print plugin.
abstract interface class FileDeliveryPort {
  /// Hands [file] to [destination]. Printing anything but a PDF throws an
  /// [ArgumentError].
  Future<void> deliver(
    DeliveredFile file, {
    FileDestination destination = FileDestination.save,
  });
}
