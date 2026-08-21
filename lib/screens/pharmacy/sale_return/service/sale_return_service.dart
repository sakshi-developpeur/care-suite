import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/sale_return_model.dart';
import 'package:hms/data_model/purchase_invoice_model.dart';

class SaleReturnService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all sale return data
  Future<SaleReturnResponse?> getSaleReturnData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getSaleReturnData);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return SaleReturnResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching sale return data: $e');
      return null;
    }
  }

  // Save new sale return data
  Future<bool> saveSaleReturnData(SaleReturnData saleReturnData) async {
    try {
      final requestBody = saleReturnData.toJson();
      
      // Add return-specific flags to distinguish from regular sale
      requestBody['isReturn'] = true;
      requestBody['returnType'] = 'sale_return';
      
      print('Sending sale return data: $requestBody');
      print('Request body type: ${requestBody.runtimeType}');
      print('Request body keys: ${requestBody.keys.toList()}');
      
      final response = await _apiRepository.postApi(
        EndPoints.saveSaleReturnData,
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
      print('Error saving sale return data: $e');
      return false;
    }
  }

  // Get all tax data for dropdown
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
}
