import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/patient_model.dart';

class GetPetientService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  Future<PatientResponse?> getPetientData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getPetientData);
      if (response.statusCode == 200  ) {
        return PatientResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching patient data: $e');
      return null;
    }
  }
}
