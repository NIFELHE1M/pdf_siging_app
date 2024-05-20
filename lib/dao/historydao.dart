import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pdf_signing_app/dao/collections_names.dart';
import 'package:pdf_signing_app/models/history.dart';


class HistoryDao{

  late CollectionReference _histories;
  late String _employeeId;


  HistoryDao(String employeeId){
    _employeeId=employeeId;
    _histories = FirebaseFirestore.instance
    .collection(CollectionNames.Employee_COLLECTION_NAME)
    .doc(_employeeId)
    .collection(CollectionNames.HISTORY_COLLECTION_NAME)
    .withConverter<History>(
      fromFirestore: (snapshots, _) => History.fromJson(snapshots.data()!),
      toFirestore: (history, _) => history.toJson(),
    );

    

  }

  Future<void> addHistory({required History history}) async{
    await _histories.add(history);
  }

 
  Future<History>? getlatestHistory() async{
    QuerySnapshot latesthistory = await _histories
    .orderBy('date',descending: true)
    .limit(1)
    .get();
    return latesthistory.docs.first.data() as History;
  }

  Future<List<History>> getAllHistoryForYear (int year) async {
    QuerySnapshot history = await _histories
        .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(DateTime(year, 1, 1)))
        .where('date', isLessThanOrEqualTo: Timestamp.fromDate(DateTime(year, 12, 31)))
        .get();
    return history.docs.map((doc) => doc.data() as History).toList();
  }

  Future<List<History>>? getAllHistory() async {

    QuerySnapshot history = await _histories
      .orderBy('date',descending: true)
      .get();

    List<History>? historiers = history.docs.map((doc) => doc.data() as History).toList();

    return historiers;
  }
}