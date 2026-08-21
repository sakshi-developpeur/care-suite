import 'package:get/get.dart';
import 'package:hms/screens/master/diagnosis_master/controller/diagnosis_master_controller.dart';

class DiagnosisMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DiagnosisMasterController>(() => DiagnosisMasterController());
  }
}
