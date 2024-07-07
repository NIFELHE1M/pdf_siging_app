import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/dao/historydao.dart';
import 'package:pdf_signing_app/dao/historydaoadmin.dart';
import 'package:pdf_signing_app/models/history.dart';

class StatistiqueController extends GetxController{

  Future<List<int>> getChartData(int year) async {

    HistoryDao historyDao = HistoryDao(Get.find<SessionVariablesController>().userId);
    
    List<Historys> histories = await historyDao.getAllHistoryForYear(year);

    // Initialize a list to store monthly counts
    List<int> monthlyCounts = List.filled(12, 0);

    // Process the history data to calculate the count for each month
    for (Historys history in histories) {
      int month = history.date.toDate().month;
      monthlyCounts[month - 1]++;
    }

    return monthlyCounts;
  }

  Future<List<int>> getChartDataforadmin(int year) async {

    HistoryDaoAdmin historyDaoadmin = HistoryDaoAdmin(Get.find<SessionVariablesController>().userId);
    
    List<Historys> histories = await historyDaoadmin.getAllHistoryForYear(year);

    // Initialize a list to store monthly counts
    List<int> monthlyCounts = List.filled(12, 0);

    // Process the history data to calculate the count for each month
    for (Historys history in histories) {
      int month = history.date.toDate().month;
      monthlyCounts[month - 1]++;
    }

    return monthlyCounts;
  }
}