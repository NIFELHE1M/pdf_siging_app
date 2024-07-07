import 'package:pdf_signing_app/models/Personel.dart';
import 'package:pdf_signing_app/models/history.dart';

class Employee extends Personel{

  late List<Historys>? history;

  Employee({
    required super.fname, 
    required super.lname,
    required super.email,
    required super.password,
    required super.phoneNumber, 
    required super.cin,
    required super.session,
    this.history
  });

  Employee.fromJson(Map<String, dynamic> json)
    : history = [],
    super(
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
    "numero_telephone": phoneNumber,
    "session" : session
  };
  
  Employee copyWith({
    String? fname,
    String? lname,
    String? email,
    String? password,
    String? phoneNumber,
    String? cin,
    String? session
  }) {
    return Employee(
      fname: fname ?? this.fname,
      lname: lname ?? this.lname,
      email: email ?? this.email,
      password: password ?? this.password,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      cin: cin ?? this.cin,
      session: session ?? this.session,
    );
  }
}