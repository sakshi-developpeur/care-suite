import 'package:get/get.dart';
import '../controller/shift_master_controller.dart';

class ShiftMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ShiftMasterController>(() => ShiftMasterController());
  }
}
