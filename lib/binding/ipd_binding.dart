import 'package:get/get.dart';
import 'package:hms/screens/receptionist_role/ipd_registration/controller/ipd_controller.dart';

class IpdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IpdController>(() => IpdController());
  }
}
