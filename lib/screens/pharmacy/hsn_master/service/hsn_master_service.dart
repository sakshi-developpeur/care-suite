import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/hsn_model.dart';

class HsnMasterService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all HSN data
  Future<HsnResponse?> getHsnData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getHsnData);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return HsnResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching HSN data: $e');
      return null;
    }
  }

  // Save new HSN data
  Future<bool> saveHsnData(HsnData hsnData) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.saveHsnData,
        hsnData.toJson(),
      );

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving HSN data: $e');
      return false;
    }
  }
}
