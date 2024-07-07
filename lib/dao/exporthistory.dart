
import 'dart:io';

import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf_signing_app/models/history.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart';

class FournisseurExcelDao {

  Future<String?> excportProduitExcelAndroidVersion(List<Historys> docs) async{
    try {
     

      final List<int> bytes=getEXcelBytes(docs);


      final String path=(await getApplicationSupportDirectory()).path;
      final File file=File('$path/history.xlsx');
      await file.writeAsBytes(bytes, flush: true);

       return file.path;
       
    } catch (e) {
      printError(info: e.toString());
      return null;
    }
  }

  List<int> getEXcelBytes(List<Historys> docs){
    int i=1;
      final Workbook workboob=Workbook();
      final Worksheet sheet=workboob.worksheets[0];
      sheet.name='History';
      sheet.getRangeByName('A$i').setText('date');
      sheet.getRangeByName('B$i').setText('file name');

      for (var doc in docs) {
        i++;
        sheet.getRangeByName('A$i').setText("${doc.date.toDate()}");
        sheet.getRangeByName('B$i').setText(doc.filename);
      }

      return workboob.saveAsStream();
  }
}