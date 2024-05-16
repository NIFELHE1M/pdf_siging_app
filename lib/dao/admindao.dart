import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pdf_signing_app/dao/collections_names.dart';
import 'package:pdf_signing_app/models/admin.dart';


class AdminDao {
  
  late CollectionReference _admins;

  AdminDao(){
    _admins = FirebaseFirestore.instance
    .collection(CollectionNames.ADMIN_COLLECTION_NAME)
    .withConverter<Admin>(
      fromFirestore: (snapshot, _) => Admin.fromJson(snapshot.data()!),
      toFirestore: (admin,_)=>admin.toJson()
    );
  }

  Future<bool> emailExists({required String email}) async{
    QuerySnapshot adminSnapshot=await _admins.where('email',isEqualTo: email).get(const GetOptions(source: Source.server));
    if(adminSnapshot.docs.isNotEmpty){
       return true;
    }
    return false;
  }

   Future<String> getAdminId({required String email}) async{
    QuerySnapshot adminSnapshot=await _admins.where('email',isEqualTo: email).get();
    return adminSnapshot.docs.first.id;
  }

    Future<Admin> getAdmin(String documentId) async{
    final snapshot = await _admins.doc(documentId).get();
    return snapshot.data() as Admin;
  }

}