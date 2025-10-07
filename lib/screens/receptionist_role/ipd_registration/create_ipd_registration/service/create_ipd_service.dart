import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/ipd_model.dart';
import 'package:hms/data_model/room_model.dart';

class CreateIpdService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Save new IPD registration
  Future<bool> saveIpdData(IpdData ipdData) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.saveIpdData,
        ipdData.toJson(),
      );

      if (response.statusCode == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving IPD data: $e');
      return false;
    }
  }

  // Update existing IPD registration
  Future<bool> updateIpdData(IpdData ipdData) async {
    try {
      final response = await _apiRepository.putApiCall(
        EndPoints.updateIpdData,
        ipdData.toJson(),
      );

      if (response.statusCode == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error updating IPD data: $e');
      return false;
    }
  }

  // Get room types for dropdown
  Future<RoomTypeResponse?> getRoomTypes() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getRoomTypes);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return RoomTypeResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching room types: $e');
      return null;
    }
  }
}
