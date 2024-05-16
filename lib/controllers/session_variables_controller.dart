// ignore_for_file: unnecessary_getters_setters
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/enum/user_filtre.dart';

class SessionVariablesController extends GetxController{

  late String _userId;
  late String _userFirstName;
  late String _userLastName;
  late UserFiltre _userType;

  bool isEmploye() => _userType == UserFiltre.employee;
  bool isAdmin() => _userType == UserFiltre.admin;

  String get userFirstName => _userFirstName;
  String get userId => _userId;
  UserFiltre get userType => _userType;
  String get userLastName => _userLastName;


  set userId(String value) => _userId = value;
  set userType(UserFiltre value) => _userType = value;
  set userFirstName(String value) => _userFirstName = value;
  set userLastName(String value) => _userLastName = value;

  void clear(){
    _userId="";
    _userFirstName="";
    _userLastName="";
    _userType=UserFiltre.none;
  }
  
}
