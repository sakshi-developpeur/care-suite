import 'package:get/get.dart';
import 'package:hms/screens/master/discount_master/controller/discount_master_controller.dart';

class DiscountMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DiscountMasterController>(() => DiscountMasterController());
  }
}
