import 'package:get/get.dart';
import 'package:hms/screens/master/department/controller/department_controller.dart';

class DepartmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DepartmentController>(() => DepartmentController());
  }
}

