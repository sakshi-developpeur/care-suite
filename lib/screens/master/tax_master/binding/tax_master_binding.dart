import 'package:get/get.dart';
import '../controller/tax_master_controller.dart';

class TaxMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TaxMasterController>(() => TaxMasterController());
  }
}
