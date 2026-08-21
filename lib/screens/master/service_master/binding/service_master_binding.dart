import 'package:get/get.dart';
import '../controller/service_master_controller.dart';

class ServiceMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServiceMasterController>(() => ServiceMasterController());
  }
}

