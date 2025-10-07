import 'package:get/get.dart';
import '../controller/category_master_controller.dart';

class CategoryMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CategoryMasterController>(() => CategoryMasterController());
  }
}
