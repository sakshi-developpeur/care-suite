import 'package:get/get.dart';
import '../controller/hsn_master_controller.dart';

class HsnMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HsnMasterController>(() => HsnMasterController());
  }
}
