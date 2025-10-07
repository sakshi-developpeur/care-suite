import 'package:get/get.dart';
import 'package:hms/screens/receptionist_role/petient_registration/controller/get_petient_controller.dart';

class GetPetientBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GetPatientController());
  }
}
