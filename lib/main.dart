import 'dart:convert';
import 'dart:ui';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:universal_html/html.dart' as html;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Edit PDF with QR Code'),
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () async {
              // Open a file picker to choose a PDF file
              
              FilePickerResult? result = await FilePicker.platform.pickFiles(
                type: FileType.custom,
                allowedExtensions: ['pdf'],
              );

              if (result != null) {
                // Get the PDF file bytes
                Uint8List pdfBytes = result.files.single.bytes!;
                
                // Call the function to edit the PDF
                await editPdfWithQrCode(pdfBytes);
              }   
              
            },
            child: Text('Edit PDF'),
          ),
        ),
      ),
    );
  }

  Future<void> editPdfWithQrCode(Uint8List pdfData) async {
  // Load the existing PDF document
  final PdfDocument document = PdfDocument(inputBytes: pdfData);

  // Get the last page of the document
  final PdfPage page = document.pages[document.pages.count - 1];

  // Create a PDF graphics object
  final PdfGraphics graphics = page.graphics;

  // Generate the QR code as an image
  final qrValidationResult = QrValidator.validate(
    data: 'https://www.example.com',
    version: QrVersions.auto,
    errorCorrectionLevel: QrErrorCorrectLevel.Q,
  );
  final qrCode = qrValidationResult.qrCode;
  final painter = QrPainter.withQr(
    qr: qrCode!,
    gapless: true,
  );

  // Convert the QR code to an image
  final image = await painter.toImage(200);
  final byteData = await image.toByteData(format: ImageByteFormat.png);
  final Uint8List imageBytes = byteData!.buffer.asUint8List();

  // Load the QR code image into a PdfBitmap
  final PdfBitmap qrImage = PdfBitmap(imageBytes);

  // Draw the QR code image on the last page
  final double pageHeight = page.getClientSize().height;
  final double qrCodeSize = 100; // Adjust size as needed
  graphics.drawImage(
      qrImage,
      Rect.fromLTWH(
          (page.getClientSize().width - qrCodeSize) / 2,
          pageHeight - qrCodeSize - 20, // 20 is the margin from bottom
          qrCodeSize,
          qrCodeSize));

  // Save the document
  final List<int> bytes = document.saveSync();
  

  // For Web
  if (kIsWeb) {
    html.AnchorElement(href: 'data:application/octet-stream;charset=utf-16le;base64,${base64.encode(bytes)}')
      ..setAttribute('download', 'edited_output.pdf')
      ..click();
  } else {
    // For Mobile (Android/iOS)
    final directory = await getApplicationDocumentsDirectory();
    final path = '${directory.path}/edited_output.pdf';
    final file = File(path);
    await file.writeAsBytes(bytes, flush: true);
    // You can open the file using any PDF viewer in the mobile device
  }
  document.dispose();
}
}