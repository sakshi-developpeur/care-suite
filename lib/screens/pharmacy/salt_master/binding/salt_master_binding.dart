import 'package:get/get.dart';
import 'package:hms/screens/pharmacy/salt_master/controller/salt_master_controller.dart';
import 'package:hms/screens/pharmacy/salt_master/service/salt_master_service.dart';

class SaltMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SaltMasterService>(() => SaltMasterService());
    Get.lazyPut<SaltMasterController>(() => SaltMasterController());
  }
}
