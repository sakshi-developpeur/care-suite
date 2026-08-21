import 'package:get/get.dart';
import 'package:hms/screens/master/medicine_time/controller/medicine_time_controller.dart';

class MedicineTimeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MedicineTimeController>(() => MedicineTimeController());
  }
}

