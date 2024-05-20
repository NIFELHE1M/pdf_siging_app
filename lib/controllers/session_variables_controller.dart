// ignore_for_file: unnecessary_getters_setters
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/enum/user_filtre.dart';
import 'package:get_storage/get_storage.dart';
class SessionVariablesController extends GetxController{

  final GetStorage _storage = GetStorage();

  late String _userId;
  late UserFiltre _userType;

  bool isEmploye() => _userType == UserFiltre.employee;
  bool isAdmin() => _userType == UserFiltre.admin;

  String get userId => _userId;
  UserFiltre get userType => _userType;


  set userId(String value){
    _userId = value;
    _storage.write('userId', value); 
  }
  set userType(UserFiltre value) {
    _userType = value;
    switch (value) {
      case UserFiltre.admin:
        _storage.write('userType', 'admin');
        break;
      case UserFiltre.employee:
        _storage.write('userType', 'employee');
        break;
      default:
        _storage.write('userType', 'none');
        break;
    }
  }

  void clear(){
    _userId="";
    _userType=UserFiltre.none;
    _storage.erase();
  }
  
  void load(){
    _userId = _storage.read('userId')??'';
    switch (_storage.read('userType')) {
      case 'admin':
        _userType = UserFiltre.admin;
        break;
      case 'employee':
        _userType = UserFiltre.employee;
        break;
      default:
        _userType = UserFiltre.none;
        break;
    }
    
  }
}
