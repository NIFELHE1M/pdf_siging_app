import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/buttomnavcontroller.dart';
import 'package:pdf_signing_app/controllers/mainpagescontroller.dart';
import 'package:pdf_signing_app/controllers/pdfsigningcontroller.dart';
import 'package:pdf_signing_app/controllers/statistiquecontroller.dart';

class HomeBinding extends Bindings{
   @override
  void dependencies(){
    Get.put<PdfSigningController>( PdfSigningController());
    Get.put<MainPageController>(MainPageController());
    Get.put<StatistiqueController>(StatistiqueController());
    Get.put<BottomNavBarController>(BottomNavBarController());
  }
}