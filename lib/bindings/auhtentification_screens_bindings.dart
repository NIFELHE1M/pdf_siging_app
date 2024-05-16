import 'package:get/get.dart';
import '../controllers/custom_text_field_contoller.dart';

class AuthentificationBindings extends Bindings {

  @override
  void dependencies(){
    Get.put<CustomTextFieldController>( CustomTextFieldController());
  }
  
}