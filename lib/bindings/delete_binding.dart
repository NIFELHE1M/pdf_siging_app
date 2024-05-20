
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/delete_controller.dart';

class DeleteBinding extends Bindings{
  @override
  void dependencies(){
    Get.put(DeleteController());
  }
}