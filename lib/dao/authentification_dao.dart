import 'package:firebase_auth/firebase_auth.dart';

import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/enum/user_filtre.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/dao/admindao.dart';
import 'package:pdf_signing_app/dao/employeedao.dart';
import 'package:pdf_signing_app/models/employe.dart';


class AuthentificationDao {
  
  static Future login({required String email,required String password}) async { 
      AdminDao adminDao=AdminDao();
      EmployeeDao employeDao = EmployeeDao();
      bool isEmploye = await employeDao.emailExists(email : email);
      bool isAdmin=await adminDao.emailExists(email: email);
      await FirebaseAuth.instance.signInWithEmailAndPassword(email:email ,password:password );
      if (!isEmploye && !isAdmin) {
        throw Exception("email-depricated");
      }else if(isEmploye){
        Get.find<SessionVariablesController>().userId=await employeDao.getEmployeeId(email: email);
        Get.find<SessionVariablesController>().userType=UserFiltre.employee;
        Get.find<SessionVariablesController>().userFirstName=(await employeDao.getEmployee( Get.find<SessionVariablesController>().userId)).fname;
        Get.find<SessionVariablesController>().userLastName=(await employeDao.getEmployee( Get.find<SessionVariablesController>().userId)).lname;
      }else if(isAdmin){
        Get.find<SessionVariablesController>().userId=await adminDao.getAdminId(email: email);
        Get.find<SessionVariablesController>().userType=UserFiltre.admin;
        Get.find<SessionVariablesController>().userFirstName=(await adminDao.getAdmin( Get.find<SessionVariablesController>().userId)).fname;
        Get.find<SessionVariablesController>().userLastName=(await adminDao.getAdmin( Get.find<SessionVariablesController>().userId)).lname;
      }
  }

  static Future resetPassword({required String email})async {
    EmployeeDao employeDao = EmployeeDao();
    bool exists=await employeDao.emailExists(email: email);
    if(!exists){
      throw Exception('user-not-found');
    }
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }

  static Future signUp(Employee employee)async {
    EmployeeDao employeDao = EmployeeDao();
    bool exist = await employeDao.sessionExists(session: employee.session);
    if(!exist){
      throw Exception("Confirmation-invalid");
    }
    await _createAccount(email: employee.email, password: employee.password);
  }

  static Future<void> _createAccount({required String email,required String password})async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
  }

  static Future<void> signOut()async {
    Get.find<SessionVariablesController>().clear();
    await FirebaseAuth.instance.signOut();
  }

  
}