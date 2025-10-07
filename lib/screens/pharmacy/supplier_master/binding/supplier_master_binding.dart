import 'package:get/get.dart';
import '../controller/supplier_master_controller.dart';

class SupplierMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SupplierMasterController>(() => SupplierMasterController());
  }
}
