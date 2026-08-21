import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/service_type_master_model.dart';

class ServiceTypeMasterService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all service type master data
  Future<ServiceTypeMasterResponse?> getServiceTypeMasterData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getServiceTypeMasterData);
      
      if (response.statusCode == 200 && response.body['status'] == 200) {
        return ServiceTypeMasterResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching service type master data: $e');
      return null;
    }
  }

  // Save new service type master
  Future<bool> saveServiceTypeMaster(ServiceTypeMasterData serviceTypeMasterData) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.saveServiceTypeMasterData,
        serviceTypeMasterData.toJson(),
      );

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving service type master: $e');
      return false;
    }
  }

  // Update existing service type master
  Future<bool> updateServiceTypeMaster(ServiceTypeMasterData serviceTypeMasterData) async {
    try {
      final response = await _apiRepository.putApiCall(
        EndPoints.updateServiceTypeMasterData,
        serviceTypeMasterData.toJson(),
      );

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error updating service type master: $e');
      return false;
    }
  }
}

