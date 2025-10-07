import 'package:get/get.dart';
import '../controller/purchase_return_controller.dart';

class PurchaseReturnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PurchaseReturnController>(() => PurchaseReturnController());
  }
}
