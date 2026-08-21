import 'package:get/get.dart';
import 'package:hms/screens/master/doctor/controller/doctor_controller.dart';

class DoctorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DoctorController>(() => DoctorController());
  }
}

