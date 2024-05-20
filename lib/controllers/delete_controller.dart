// ignore_for_file: use_build_context_synchronously
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/dao/employeedao.dart';
import 'package:pdf_signing_app/screens/alert_dialog.dart';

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
          Navigator.pop(context);
          Navigator.pop(context);
          Get.back();
        });
    }
}