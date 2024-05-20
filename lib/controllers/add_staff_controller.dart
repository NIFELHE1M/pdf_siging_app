// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/dao/employeedao.dart';
import 'package:pdf_signing_app/models/employe.dart';
import 'package:pdf_signing_app/screens/alert_dialog.dart';

class AddStaffController extends GetxController{

  Future<void> addemployee({
    required BuildContext context,
    required String session
  }) async {

    try {

      EmployeeDao employeeDao = EmployeeDao();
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

      await employeeDao.addEmployee(
        employee: Employee(
          fname: '', 
          lname: '', 
          email: '', 
          password: '', 
          phoneNumber: '', 
          cin: '', 
          session: session
        )
      );
      
      CustomAlertDialog.show(
            context: context,
            message: "the new employee is added".tr, //translation
            type: AlertType.comfirmation,
            onTap: () {
              Navigator.pop(context);
              Get.back();
            });

    } catch (e){
        Navigator.pop(context);
        CustomAlertDialog.show(
            context: context,
            message: "58".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      
    }
  }
}