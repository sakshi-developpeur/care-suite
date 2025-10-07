import 'package:get/get.dart';
import 'package:hms/screens/receptionist_role/ipd_registration/create_ipd_registration/controller/create_ipd_controller.dart';

class CreateIpdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateIpdController>(() => CreateIpdController());
  }
}
