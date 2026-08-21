import 'package:get/get.dart';
import 'package:hms/screens/pharmacy/sale_return/controller/sale_return_controller.dart';

class SaleReturnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SaleReturnController>(
      () => SaleReturnController(),
    );
  }
}
