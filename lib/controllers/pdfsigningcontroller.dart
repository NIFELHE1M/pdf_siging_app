// ignore_for_file: use_build_context_synchronously
import 'dart:convert';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/dao/employeedao.dart';
import 'package:pdf_signing_app/dao/historydao.dart';
import 'package:pdf_signing_app/models/employe.dart';
import 'package:pdf_signing_app/models/history.dart';
import 'package:pdf_signing_app/screens/alert_dialog.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:universal_html/html.dart' as html;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class PdfSigningController extends GetxController{

  static var counter = 0;

  Future<void> addHistorytoDB(Uint8List pdfData, String filename, BuildContext context) async{

    try {
      HistoryDao historyDao = HistoryDao(Get.find<SessionVariablesController>().userId);

      await editPdfWithQrCode(pdfData, filename);

      await historyDao.addHistory(
        history: History(
          Timestamp.fromMillisecondsSinceEpoch(DateTime.now().millisecondsSinceEpoch),
          filename
        )
      );

      CustomAlertDialog.show(
        type: AlertType.comfirmation,
        context: context,
        message: "90".tr,
        onTap: () {
          Navigator.pop(context);
          Get.back();
        }
      );

    } catch (e) {
      CustomAlertDialog.show(
        type: AlertType.warning,
        context: context,
        message: "58".tr,
        onTap: () {
          Navigator.pop(context);
          Get.back();
        }
      );
    }

  }
  
  Future<void> editPdfWithQrCode(Uint8List pdfData ,String filename) async {

    print(1);
    EmployeeDao employeeDao = EmployeeDao();

    Employee employee = await employeeDao.getEmployee(Get.find<SessionVariablesController>().userId);

    print(2);
  // Load the existing PDF document
    final PdfDocument document = PdfDocument(inputBytes: pdfData);

    // Get the last page of the document
    final PdfPage page = document.pages[document.pages.count - 1];

    // Create a PDF graphics object
    final PdfGraphics graphics = page.graphics;

    // Generate the QR code as an image
    final qrValidationResult = QrValidator.validate(
      data: "name : ${employee.fname} \nprenom : ${employee.lname} \nsession : ${employee.session} \ndate of the signed document : ${DateTime.now()}",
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
     // Draw the QR code image on the last page
  final double pageHeight = page.getClientSize().height;
  final double pageWidth = page.getClientSize().width;
  final double qrCodeSize = 50; // Adjust size as needed
  final double qrCodeX = (pageWidth - qrCodeSize) / 2;
  final double qrCodeY = pageHeight - qrCodeSize - 290; // Adjust position as needed

  graphics.drawImage(
    qrImage,
    Rect.fromLTWH(qrCodeX, qrCodeY, qrCodeSize, qrCodeSize),
  );

  // Draw the text next to the QR code
  final String text = "This document is signed by the ANP\nemployee ${employee.fname} ${employee.lname}.\nAny attempt to reuse this signature\nwill be punished by the law.";
  final PdfFont font = PdfStandardFont(PdfFontFamily.helvetica, 12);
  final double textX = qrCodeX + qrCodeSize + 10; // Adjust position as needed
  final double textY = qrCodeY; // Align with the top of the QR code
  final Size textSize = font.measureString(text);

  graphics.drawString(
    text,
    font,
    bounds: Rect.fromLTWH(textX, textY, textSize.width, textSize.height),
    brush: PdfBrushes.blue,
  );


    print(3);
    // Save the document
    final List<int> bytes = await document.save();
    
    print(4);
    // For Web
    if (kIsWeb) {
      html.AnchorElement(href: 'data:application/octet-stream;charset=utf-16le;base64,${base64.encode(bytes)}')
        ..setAttribute('download', 'edited_output.pdf')
        ..click();
    } else {
      print(5);
      final directory = await getDownloadsDirectory();
      print(6);
      final path = '${directory?.path}/edited_output:$filename.pdf';
      counter++;
      print(7);
      final file = File(path);
      print(8);
      await file.writeAsBytes(bytes);
      print(9);
      // You can open the file using any PDF viewer in the mobile device
    }
    document.dispose();
  }
}
