import 'package:pdf_signing_app/models/Personel.dart';


class Admin extends Personel{

  Admin(
    {
      required super.lname,
      required super.fname, 
      required super.email, 
      required super.password, 
      required super.phoneNumber, 
      required super.cin,
      required super.session
    }
  );

  factory Admin.fromJson(Map<String, dynamic> json)=>Admin(
    fname:  json['prenom'] as String,
    lname: json['nom'] as String,
    email: json['email'] as String,
    password: "#########",
    cin: json['cin'] as String,
    phoneNumber: json['numero_telephone'] as String,
    session: json['session'] as String
  );

  Map<String,dynamic> toJson()=>{
    "nom":lname,
    "prenom":fname,
    "email":email,
    "cin":cin,
    "numero_telephone":phoneNumber,
    "session" : session
  };
}