import 'package:get/get.dart';
import '../controller/ambulance_master_controller.dart';

class AmbulanceMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AmbulanceMasterController>(() => AmbulanceMasterController());
  }
}
