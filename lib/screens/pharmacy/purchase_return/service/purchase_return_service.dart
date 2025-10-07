import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/purchase_return_model.dart';
import 'package:hms/data_model/supplier_model.dart';
import 'package:hms/data_model/tax_model.dart';

class PurchaseReturnService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Fetch all purchase return data
  Future<PurchaseReturnResponse?> getPurchaseReturnData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getPurchaseReturnData);
      
      if (response.statusCode == 200 && response.body['status'] == 200) {
        return PurchaseReturnResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching purchase return data: $e');
      return null;
    }
  }

  /// Fetch all supplier data for dropdown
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

  /// Fetch all tax data for dropdown
  Future<TaxResponse?> getTaxData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getAllTax);
      
      if (response.statusCode == 200 && response.body['status'] == 200) {
        return TaxResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching tax data: $e');
      return null;
    }
  }

  /// Save purchase return data
  Future<bool> savePurchaseReturnData(PurchaseReturnData purchaseReturnData) async {
    try {
      print('Saving purchase return data: ${purchaseReturnData.toJson()}');
      final response = await _apiRepository.postApi(
        EndPoints.savePurchaseReturnData,
        purchaseReturnData.toJson(),
      );
      print('Purchase return save response: ${response.statusCode}');
      print('Purchase return save response body: ${response.body}');
      return response.statusCode == 200;
    } catch (e) {
      print('Error saving purchase return data: $e');
      throw Exception('Error saving purchase return data: $e');
    }
  }
}
