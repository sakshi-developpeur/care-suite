import 'package:get/get.dart';
import '../controller/insurance_master_controller.dart';

class InsuranceMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InsuranceMasterController>(() => InsuranceMasterController());
  }
}
