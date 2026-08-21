import 'package:get/get.dart';
import '../controller/test_type_master_controller.dart';

class TestTypeMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TestTypeMasterController>(() => TestTypeMasterController());
  }
}
