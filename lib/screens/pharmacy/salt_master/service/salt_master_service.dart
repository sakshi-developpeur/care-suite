import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/salt_master_model.dart';

class SaltMasterService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all salt master data
  Future<SaltMasterResponse> getSaltMasterData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getSaltMasterData);
      return SaltMasterResponse.fromJson(response.body);
    } catch (e) {
      throw Exception('Failed to fetch salt master data: $e');
    }
  }

  /// Save salt master data
  Future<SaltMasterResponse> saveSaltMasterData(Map<String, dynamic> data) async {
    try {
      print('Service: Sending data to API: $data');
      final response = await _apiRepository.postApi(EndPoints.saveSaltMasterData, data);
      print('Service: API response body: ${response.body}');
      print('Service: API response status: ${response.statusCode}');
      
      final result = SaltMasterResponse.fromJson(response.body);
      print('Service: Parsed response: ${result.status} - ${result.message}');
      return result;
    } catch (e) {
      print('Service: Error in saveSaltMasterData: $e');
      throw Exception('Failed to save salt master data: $e');
    }
  }

  /// Update salt master data
  Future<SaltMasterResponse> updateSaltMasterData(Map<String, dynamic> data) async {
    try {
      print('Service: Updating salt master data: $data');
      final response = await _apiRepository.putApiCall(EndPoints.updateSaltMasterData, data);
      print('Service: Update API response body: ${response.body}');
      print('Service: Update API response status: ${response.statusCode}');
      
      final result = SaltMasterResponse.fromJson(response.body);
      print('Service: Parsed update response: ${result.status} - ${result.message}');
      return result;
    } catch (e) {
      print('Service: Error in updateSaltMasterData: $e');
      throw Exception('Failed to update salt master data: $e');
    }
  }
}
