import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/dao/collections_names.dart';
import 'package:pdf_signing_app/models/employe.dart';


class EmployeeDao {
  
  late CollectionReference _employees;

  EmployeeDao(){
    _employees = FirebaseFirestore.instance
    .collection(CollectionNames.Employee_COLLECTION_NAME)
    .withConverter<Employee>(
      fromFirestore: (snapshot, _) => Employee.fromJson(snapshot.data() as Map<String,dynamic>),
      toFirestore: (employee,_)=>employee.toJson()
    );
  }

  Future<bool> emailExists({required String email}) async{
    QuerySnapshot employeeSnapshot=await _employees.where('email',isEqualTo: email).get(const GetOptions(source: Source.server));
    if(employeeSnapshot.docs.isNotEmpty){
       return true;
    }
    return false;
  }

  Future<bool> sessionExists({required String session}) async{
    QuerySnapshot employeeSnapshot = await FirebaseFirestore.instance
    .collection(CollectionNames.Employee_COLLECTION_NAME).where('session',isEqualTo: session).get();
    if(employeeSnapshot.docs.isNotEmpty){
       return true;
    }
    return false;
  }

  Future<String> getEmployeeId({required String email}) async{
    QuerySnapshot employeeSnapshot=await _employees.where('email',isEqualTo: email).get();
    return employeeSnapshot.docs.first.id;
  }

  Stream<QuerySnapshot> getAllEmployeesStream() {
    CollectionReference patientsCollection =
        FirebaseFirestore.instance.collection(CollectionNames.Employee_COLLECTION_NAME);

    return patientsCollection.snapshots();
  }

  Future<void> deleteemployee(String session) async {
    try {
      QuerySnapshot employeeSnapshot = await FirebaseFirestore.instance
          .collection(CollectionNames.Employee_COLLECTION_NAME)
          .where('session',isEqualTo: session)
          .get();
      
      if (employeeSnapshot.docs.isNotEmpty) {
        DocumentSnapshot documentSnapshot = await FirebaseFirestore.instance
          .collection(CollectionNames.Employee_COLLECTION_NAME)
          .doc(employeeSnapshot.docs.first.id)
          .get();
        QuerySnapshot historySnapshot = await documentSnapshot.reference
            .collection(CollectionNames.HISTORY_COLLECTION_NAME)
            .get();
        for (QueryDocumentSnapshot historySnapshot in historySnapshot.docs) {
          if (historySnapshot.exists) {
            await historySnapshot.reference.delete();
          }
        }
        await documentSnapshot.reference.delete();
      }
    } catch (e) {
      printError();
    }
  }



  Future<Employee> getEmployee(String documentId) async{
    final snapshot = await _employees.doc(documentId).get();
    return snapshot.data() as Employee;
  }

  Future<void> addEmployee({required Employee employee}) async{
    await _employees.add(employee);
  }

  Future<void> signupEmployee({required Employee employee}) async{
    QuerySnapshot employeeSnapshot=await FirebaseFirestore.instance
    .collection(CollectionNames.Employee_COLLECTION_NAME).where('session',isEqualTo: employee.session).get();

    FirebaseFirestore.instance
    .collection(CollectionNames.Employee_COLLECTION_NAME)
    .doc(employeeSnapshot.docs.first.id)
    .set({'cin':employee.cin},SetOptions(merge: true),);

    FirebaseFirestore.instance
    .collection(CollectionNames.Employee_COLLECTION_NAME)
    .doc(employeeSnapshot.docs.first.id)
    .set({'email':employee.email},SetOptions(merge: true),);

    FirebaseFirestore.instance
    .collection(CollectionNames.Employee_COLLECTION_NAME)
    .doc(employeeSnapshot.docs.first.id)
    .set({'nom':employee.lname},SetOptions(merge: true),);

    FirebaseFirestore.instance
    .collection(CollectionNames.Employee_COLLECTION_NAME)
    .doc(employeeSnapshot.docs.first.id)
    .set({'prenom':employee.fname},SetOptions(merge: true),);

    FirebaseFirestore.instance
    .collection(CollectionNames.Employee_COLLECTION_NAME)
    .doc(employeeSnapshot.docs.first.id)
    .set({'numero_telephone':employee.phoneNumber},SetOptions(merge: true),);

   
  }
}