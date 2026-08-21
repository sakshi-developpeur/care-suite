import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/supplier_model.dart';

class SupplierMasterService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all supplier data
  Future<SupplierResponse?> getSupplierData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getSupplierData);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return SupplierResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching supplier data: $e');
      return null;
    }
  }

  // Save new supplier data
  Future<bool> saveSupplierData(SupplierData supplierData) async {
    try {
      final requestBody = supplierData.toJson();
      print('Sending supplier data: $requestBody');
      print('Request body type: ${requestBody.runtimeType}');
      print('Request body keys: ${requestBody.keys.toList()}');
      
      final response = await _apiRepository.postApi(
        EndPoints.saveSupplierData,
        requestBody,
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');
      print('Response body type: ${response.body.runtimeType}');

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving supplier data: $e');
      return false;
    }
  }

  // Update existing supplier data
  Future<bool> updateSupplierData(SupplierData supplierData) async {
    try {
      final requestBody = supplierData.toJson();
      print('Updating supplier data: $requestBody');
      
      final response = await _apiRepository.putApiCall(
        EndPoints.updateSupplierData,
        requestBody,
      );

      print('Update response status: ${response.statusCode}');
      print('Update response body: ${response.body}');

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error updating supplier data: $e');
      return false;
    }
  }
}
