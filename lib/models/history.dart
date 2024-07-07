import 'package:cloud_firestore/cloud_firestore.dart';

class Historys {
  late Timestamp date;
  late String filename;
  

  Historys(this.date,this.filename);

  Historys.fromJson(Map<String, dynamic> json){
    date = json['date'] as Timestamp;
    filename = json['filename'] as String;
  }

  Map<String, dynamic> toJson() => {
    "date" : date,
    "filename" : filename  
  };

  
}