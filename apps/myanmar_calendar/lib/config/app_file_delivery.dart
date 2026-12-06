import 'package:file_picker/file_picker.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_core/shared_core.dart';

/// [FileDeliveryPort] with the file picker's save dialog, the share sheet
/// and the system print dialog, on phones, desktop and web.
class AppFileDelivery implements FileDeliveryPort {
  const AppFileDelivery();

  @override
  Future<void> deliver(
    DeliveredFile file, {
    FileDestination destination = FileDestination.save,
  }) async {
    switch (destination) {
      case FileDestination.save:
        await FilePicker.platform.saveFile(
          dialogTitle: 'Save ${file.name}',
          fileName: file.name,
          bytes: file.bytes,
        );
      case FileDestination.share:
        await SharePlus.instance.share(
          ShareParams(
            title: file.name,
            subject: file.name,
            files: [
              XFile.fromData(
                file.bytes,
                mimeType: file.mimeType,
                name: file.name,
              ),
            ],
            fileNameOverrides: [file.name],
          ),
        );
      case FileDestination.print:
        if (!file.isPdf) {
          throw ArgumentError('Only PDF files can be printed.');
        }
        await Printing.layoutPdf(
          name: file.name,
          onLayout: (_) async => file.bytes,
        );
    }
  }
}
