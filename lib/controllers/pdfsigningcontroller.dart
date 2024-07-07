// ignore_for_file: use_build_context_synchronously
import 'dart:convert';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/dao/admindao.dart';
import 'package:pdf_signing_app/dao/employeedao.dart';
import 'package:pdf_signing_app/dao/historydao.dart';
import 'package:pdf_signing_app/dao/historydaoAdmin.dart';
import 'package:pdf_signing_app/models/admin.dart';
import 'package:pdf_signing_app/models/employe.dart';
import 'package:pdf_signing_app/models/history.dart';
import 'package:pdf_signing_app/screens/alert_dialog.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:universal_html/html.dart' as html;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class PdfSigningController extends GetxController{


  Future<void> addHistorytoDB(Uint8List pdfData, String filename, BuildContext context) async{

    try {
      editpdf(pdfData, filename);

      if (Get.find<SessionVariablesController>().isEmploye()) {
        HistoryDao historyDao = HistoryDao(Get.find<SessionVariablesController>().userId);
        
        await historyDao.addHistory(
          history: Historys(
            Timestamp.fromMillisecondsSinceEpoch(DateTime.now().millisecondsSinceEpoch),
            filename
          )
        );
      }

      if (Get.find<SessionVariablesController>().isAdmin()) {
        HistoryDaoAdmin historyDaoAdmin = HistoryDaoAdmin(Get.find<SessionVariablesController>().userId);
        
        await historyDaoAdmin.addHistory(
          history: Historys(
            Timestamp.fromMillisecondsSinceEpoch(DateTime.now().millisecondsSinceEpoch),
            filename
          )
        );
      }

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
  
  void editpdf(Uint8List data, String filename) async {
    print(1);

    final PdfDocument document = PdfDocument(inputBytes: data);

    final PdfPage page = document.pages[document.pages.count - 1];

    final PdfGraphics graphics = page.graphics;

    print(2);

    if (Get.find<SessionVariablesController>().isAdmin()) {
      print(3);

      Admin admin = await AdminDao().getAdmin(Get.find<SessionVariablesController>().userId);

      print(4);

      final qrValidationResult = QrValidator.validate(
        data: "name : ${admin.fname} \nprenom : ${admin.lname} \nsession : ${admin.session} \ndate of the signed document : ${DateTime.now()}",
        version: QrVersions.auto,
        errorCorrectionLevel: QrErrorCorrectLevel.Q,
      );

      print(5);

      final qrCode = qrValidationResult.qrCode;
      final painter = QrPainter.withQr(
        qr: qrCode!,
        gapless: true,
      );

      print(6);

      final image = await painter.toImage(200);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      final Uint8List imageBytes = byteData!.buffer.asUint8List();

      print(7);
      // Load the QR code image into a PdfBitmap
      final PdfBitmap qrImage = PdfBitmap(imageBytes);
      print(8);
      // Draw the QR code image on the last page
      // Draw the QR code image on the last page
      final double pageHeight = page.getClientSize().height;
      final double pageWidth = page.getClientSize().width;
      final double qrCodeSize = 50; // Adjust size as needed
      final double qrCodeX = (pageWidth - qrCodeSize) / 2;
      final double qrCodeY = pageHeight - qrCodeSize - 290; // Adjust position as needed
      print(9);
      graphics.drawImage(
        qrImage,
        Rect.fromLTWH(qrCodeX, qrCodeY, qrCodeSize, qrCodeSize),
      );
      print(10);
      // Draw the text next to the QR code
      final String text = "This document is signed by the ANP\nemployee ${admin.fname} ${admin.lname}.\nAny attempt to reuse this signature\nwill be punished by the law.";
      final PdfFont font = PdfStandardFont(PdfFontFamily.helvetica, 12);
      final double textX = qrCodeX + qrCodeSize + 10; // Adjust position as needed
      final double textY = qrCodeY; // Align with the top of the QR code
      final Size textSize = font.measureString(text);
      print(11);
      graphics.drawString(
        text,
        font,
        bounds: Rect.fromLTWH(textX, textY, textSize.width, textSize.height),
        brush: PdfBrushes.blue,
      );

      print(12);
      // Save the document
      final List<int> bytes = await document.save();

      print(13);
      if (kIsWeb) {
        html.AnchorElement(href: 'data:application/octet-stream;charset=utf-16le;base64,${base64.encode(bytes)}')
          ..setAttribute('download', 'edited_output.pdf')
          ..click();
      } else {
        final String path=(await getApplicationSupportDirectory()).path;

        final File file=File('$path/$filename.xlsx');
        await file.writeAsBytes(bytes, flush: true);

        await OpenFile.open(file.path);
      }
    }

    if(Get.find<SessionVariablesController>().isEmploye()){
      Employee employee = await EmployeeDao().getEmployee(Get.find<SessionVariablesController>().userId);

      print(4);

      final qrValidationResult = QrValidator.validate(
        data: "name : ${employee.fname} \nprenom : ${employee.lname} \nsession : ${employee.session} \ndate of the signed document : ${DateTime.now()}",
        version: QrVersions.auto,
        errorCorrectionLevel: QrErrorCorrectLevel.Q,
      );

      print(5);

      final qrCode = qrValidationResult.qrCode;
      final painter = QrPainter.withQr(
        qr: qrCode!,
        gapless: true,
      );

      print(6);

      final image = await painter.toImage(200);
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      final Uint8List imageBytes = byteData!.buffer.asUint8List();

      print(7);
      // Load the QR code image into a PdfBitmap
      final PdfBitmap qrImage = PdfBitmap(imageBytes);
      print(8);
      // Draw the QR code image on the last page
      // Draw the QR code image on the last page
      final double pageHeight = page.getClientSize().height;
      final double pageWidth = page.getClientSize().width;
      final double qrCodeSize = 50; // Adjust size as needed
      final double qrCodeX = (pageWidth - qrCodeSize) / 2;
      final double qrCodeY = pageHeight - qrCodeSize - 290; // Adjust position as needed
      print(9);
      graphics.drawImage(
        qrImage,
        Rect.fromLTWH(qrCodeX, qrCodeY, qrCodeSize, qrCodeSize),
      );
      print(10);
      // Draw the text next to the QR code
      final String text = "This document is signed by the ANP\nemployee ${employee.fname} ${employee.lname}.\nAny attempt to reuse this signature\nwill be punished by the law.";
      final PdfFont font = PdfStandardFont(PdfFontFamily.helvetica, 12);
      final double textX = qrCodeX + qrCodeSize + 10; // Adjust position as needed
      final double textY = qrCodeY; // Align with the top of the QR code
      final Size textSize = font.measureString(text);
      print(11);
      graphics.drawString(
        text,
        font,
        bounds: Rect.fromLTWH(textX, textY, textSize.width, textSize.height),
        brush: PdfBrushes.blue,
      );

      print(12);
      // Save the document
      final List<int> bytes = await document.save();

      print(13);
      if (kIsWeb) {
        html.AnchorElement(href: 'data:application/octet-stream;charset=utf-16le;base64,${base64.encode(bytes)}')
          ..setAttribute('download', 'edited_output.pdf')
          ..click();
      } else {
        final String path=(await getApplicationSupportDirectory()).path;

        final File file=File('$path/$filename.xlsx');
        await file.writeAsBytes(bytes, flush: true);

        await OpenFile.open(file.path);
      }
    }


  }
  /* void editPdfWithQrCode(Uint8List pdfData ,String filename) async {

    Personel employee;

    if (Get.find<SessionVariablesController>().isAdmin()) {
      employee = await AdminDao().getAdmin(Get.find<SessionVariablesController>().userId) as Personel;
    } else {
      employee = await EmployeeDao().getEmployee(Get.find<SessionVariablesController>().userId) as Personel;
    }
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


    // Save the document
    final List<int> bytes = await document.save();
    
    
    // For Web
    if (kIsWeb) {
      html.AnchorElement(href: 'data:application/octet-stream;charset=utf-16le;base64,${base64.encode(bytes)}')
        ..setAttribute('download', 'edited_output.pdf')
        ..click();
    } else {
      final directory = await getDownloadsDirectory();
      final path = '${directory?.path}/edited_output:$filename.pdf';
      final file = File(path);
      await file.writeAsBytes(bytes);
      // You can open the file using any PDF viewer in the mobile device
    }
    document.dispose();
  } */
}
