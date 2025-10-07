import 'package:get/get.dart';
import '../controller/item_master_controller.dart';

class ItemMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemMasterController>(() => ItemMasterController());
  }
}
