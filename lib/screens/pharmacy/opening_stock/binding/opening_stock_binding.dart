import 'package:get/get.dart';
import 'package:hms/screens/pharmacy/opening_stock/controller/opening_stock_controller.dart';
import 'package:hms/screens/pharmacy/opening_stock/service/opening_stock_service.dart';

class OpeningStockBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OpeningStockService>(() => OpeningStockService());
    Get.lazyPut<OpeningStockController>(() => OpeningStockController());
  }
}
