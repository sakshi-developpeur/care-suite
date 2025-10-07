import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/patient_model.dart';

class CreateRegistrationService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  Future<bool> savePatientData(PatientData patientData) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.savePatientData,
        patientData.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving patient data: $e');
      return false;
    }
  }

  Future<bool> updatePatientData(PatientData patientData) async {
    try {
      final response = await _apiRepository.putApiCall(
        EndPoints.updatePatientData,
        patientData.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error updating patient data: $e');
      return false;
    }
  }
}
