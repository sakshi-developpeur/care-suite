import 'package:get/get.dart';
import 'package:hms/screens/receptionist_role/petient_registration/create_patient_registration/controller/create_patient_registration_controller.dart';

class CreatePatientRegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreatePatientRegistrationController>(
      () => CreatePatientRegistrationController(),
    );
  }
}
