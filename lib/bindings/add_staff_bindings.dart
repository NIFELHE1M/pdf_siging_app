import 'package:get/get.dart';

import '../controllers/add_staff_controller.dart';
import '../controllers/custom_text_field_contoller.dart';

class AddStaffBinding extends Bindings {

  @override
  void dependencies(){
    Get.put(AddStaffController());
    Get.put<CustomTextFieldController>( CustomTextFieldController());
  }
  
}