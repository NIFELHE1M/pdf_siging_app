// ignore_for_file: use_build_context_synchronously
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:pdf_signing_app/dao/employeedao.dart';
import 'package:pdf_signing_app/models/employe.dart';

import '../dao/authentification_dao.dart';
import '../screens/alert_dialog.dart';

class AuthentificationController extends GetxController {
  //************************************
  //Login Function
  //***************************
  Future<void> login(
      {
        required BuildContext context,
        required String email,
        required String password
      }) async {
      try {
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

        await AuthentificationDao.login(
            email: email.trim(), 
            password: password.trim()
          );

        
        Navigator.pop(context);
        Navigator.pop(context);
        Get.offAllNamed(
          '/home',
        );
      } on FirebaseAuthException catch (e) {
        Navigator.pop(context);

        if (e.code == "invalid-credential") {
          CustomAlertDialog.show(
              onTap: () {
                Navigator.pop(context);
                Get.back();
              },
              type: AlertType.warning,
              context: context,
              message: "64".tr);
        } else {
          CustomAlertDialog.show(
              type: AlertType.warning,
              context: context,
              message: "58".tr,
              onTap: () {
                Navigator.pop(context);
                Get.back();
              });
        }
      } on Exception catch(e) {
        if (e.toString() == "Exception: email-depricated") {
        CustomAlertDialog.show(
            context: context,
            message: "email doesn't exist".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
              Navigator.pop(context);
              Get.back();
            });
      }
      }
  }

  //************************************
  //SignUp Function
  //***************************
  Future<void> signUp(
      {
        required BuildContext context,
        required String firstName,
        required String lastName,
        required String id,
        required String email,
        required String password,
        required String phoneNumber,
        required String confirmationPassword,
        required String session
      }
    ) async {
    try {
      EmployeeDao employeeDao=EmployeeDao();

      if (password != confirmationPassword) {
        throw Exception("Confirmation-password-invalid");
      }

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

      await AuthentificationDao.signUp(
       Employee(lname: lastName, fname: firstName, email: email, password: password, phoneNumber: phoneNumber, cin: id, session: session)
      );

      await employeeDao.signupEmployee(employee: Employee(lname: lastName, fname: firstName, email: email, password: password, phoneNumber: phoneNumber, cin: id, session: session));
      Navigator.pop(context);

      CustomAlertDialog.show(
          context: context,
          message: "63".tr,
          type: AlertType.comfirmation,
          onTap: () {
            Navigator.pop(context);
          });
    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);
      if (e.code == "email-already-in-use") {
        CustomAlertDialog.show(
            context: context,
            message: "62".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      } else if (e.code == "invalid-email") {
        CustomAlertDialog.show(
            context: context,
            message: "61".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      } else {
        CustomAlertDialog.show(
            context: context,
            message: "58".tr,
            type: AlertType.comfirmation,
            onTap: () {
              Navigator.pop(context);
            });
      }
    } on Exception catch (e) {
      if (e.toString() == "Exception: Confirmation-password-invalid") {
        CustomAlertDialog.show(
            context: context,
            message: "46".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      }else if (e.toString() == "Exception: invalid-email") {
        Navigator.pop(context);
        CustomAlertDialog.show(
            context: context,
            message: "58".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      }else if(e.toString() == "Exception: Confirmation-invalid"){
        Navigator.pop(context);
        CustomAlertDialog.show(
            context: context,
            message: "session-doesn't-exist",
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      }
    }
  }

  //************************************
  //ResetPassword Function
  //***************************
  Future<void> resetPassword(
      {required String email, required BuildContext context}) async {
    try {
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

      await AuthentificationDao.resetPassword(email: email);

      Navigator.pop(context);

      CustomAlertDialog.show(
          context: context,
          message: "59".tr,
          type: AlertType.comfirmation,
          onTap: () {
            Navigator.pop(context);
            Get.back();
          });
    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);

      if (e.code == 'ERROR_USER_NOT_FOUND') {
        CustomAlertDialog.show(
            context: context,
            message: "57".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      } else {
        CustomAlertDialog.show(
            context: context,
            message: "58".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      }
    }on Exception catch(e){
      if(e.toString()=='Exception: user-not-found'){
        Navigator.pop(context);
        CustomAlertDialog.show(
            context: context,
            message: "57".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      }
    }
  }

  //************************************
  //signOut Function
  //***************************
  Future<void> signOut(BuildContext context) async {
    try {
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

      await AuthentificationDao.signOut();

      Navigator.pop(context);

      Get.offAllNamed('/');
    } catch (e) {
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
