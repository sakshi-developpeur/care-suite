import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/service_master_model.dart';

class ServiceMasterService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all service master data
  Future<ServiceMasterResponse?> getServiceMasterData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getServiceMasterData);
      
      if (response.statusCode == 200 && response.body['status'] == 200) {
        return ServiceMasterResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching service master data: $e');
      return null;
    }
  }

  // Save new service master
  Future<bool> saveServiceMaster(ServiceMasterData serviceMasterData) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.saveServiceMasterData,
        serviceMasterData.toJson(),
      );

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving service master: $e');
      return false;
    }
  }
}

