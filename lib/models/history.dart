import 'package:cloud_firestore/cloud_firestore.dart';

class History {
  late Timestamp date;
  late String filename;
  

  History(this.date,this.filename);

  History.fromJson(Map<String, dynamic> json){
    date = json['date'] as Timestamp;
    filename = json['filename'] as String;
  }

  Map<String, dynamic> toJson() => {
    "date" : date,
    "filename" : filename  
  };

  
}