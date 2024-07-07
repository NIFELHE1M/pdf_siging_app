// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:flutter/src/widgets/navigator.dart' as navig;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/dao/employeedao.dart';
import 'package:pdf_signing_app/dao/exporthistory.dart';
import 'package:pdf_signing_app/dao/historydao.dart';
import 'package:pdf_signing_app/screens/alert_dialog.dart';
import 'package:open_file/open_file.dart';
import 'package:pdf_signing_app/models/history.dart';
import 'package:universal_html/html.dart';


class DeleteController extends GetxController {
  
  late EmployeeDao _employeeDao;

  DeleteController(){
    _employeeDao = EmployeeDao();
  }

  Stream<QuerySnapshot> getAllEmployees(){
    return _employeeDao.getAllEmployeesStream();
  }

  void deleteItem(String itemId, BuildContext context) async{
      showDialog(
          context: context,
          builder: (context) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.secondary,
              ),
            );
          },
          barrierDismissible: false);
      await _employeeDao.deleteemployee(itemId);
      CustomAlertDialog.show(
        context: context,
        message: "the employee is deleted".tr, //translation
        type: AlertType.comfirmation,
        onTap: () {
          navig.Navigator.pop(context);
          navig.Navigator.pop(context);
        });
    }

  Future<void> exportExel(String id, BuildContext context) async{
    try{
      FournisseurExcelDao excelDao = FournisseurExcelDao();

      HistoryDao historyDao = HistoryDao(id);

      List<Historys>? history = await historyDao.getAllHistory();

      if(history == null)throw Exception('no-supliers-to-upload');

      if(kIsWeb){
        List<int> bytes = excelDao.getEXcelBytes(history);
        AnchorElement(
          href:
              'data:application/octet-stream;charset=utf-16le;base64,${base64.encode(bytes)}')
        ..setAttribute('download', 'history.xlsx')
        ..click();
      }else{
        String? filePath= await excelDao.excportProduitExcelAndroidVersion(history);
        if(filePath==null) throw Exception('_');
        await OpenFile.open(filePath);
      }
    }catch(e){
      CustomAlertDialog.show(
        context: context,
        message: 'the history is not exported'.tr, //translation
        type: AlertType.warning,
        onTap: () {
          navig.Navigator.pop(context);
          navig.Navigator.pop(context);
        });
    }
  }

}