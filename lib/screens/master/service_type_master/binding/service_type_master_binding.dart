import 'package:get/get.dart';
import '../controller/service_type_master_controller.dart';

class ServiceTypeMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ServiceTypeMasterController>(() => ServiceTypeMasterController());
  }
}

