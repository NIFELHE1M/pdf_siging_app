import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/dao/historydao.dart';
import 'package:pdf_signing_app/dao/historydaoAdmin.dart';
import 'package:pdf_signing_app/models/history.dart';

class MainPageController extends GetxController{

  late HistoryDao _historyDao;
  late HistoryDaoAdmin _historyDaoAdmin;

  MainPageController(){
    _historyDao = HistoryDao(Get.find<SessionVariablesController>().userId);
    _historyDaoAdmin = HistoryDaoAdmin(Get.find<SessionVariablesController>().userId);
  }

  Future<Historys>? getLatestdocSigned(){
    return _historyDao.getlatestHistory();
  }

  Future<List<Historys>>? getallhistory(){
    return _historyDao.getAllHistory();
  }
  
  Future<Historys>? getLatestdocSignedAdmin(){
    return _historyDaoAdmin.getlatestHistory();
  }

  Future<List<Historys>>? getallhistoryAdmin(){
    return _historyDaoAdmin.getAllHistory();
  }
}