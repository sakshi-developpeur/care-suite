import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/sale_invoice_model.dart';
import 'package:hms/data_model/purchase_invoice_model.dart';

class SaleInvoiceService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all sale invoice data
  Future<SaleInvoiceResponse?> getSaleInvoiceData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getSaleInvoiceData);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return SaleInvoiceResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching sale invoice data: $e');
      return null;
    }
  }

  // Save new sale invoice data
  Future<bool> saveSaleInvoiceData(SaleInvoiceData saleInvoiceData) async {
    try {
      final requestBody = saleInvoiceData.toJson();
      print('Sending sale invoice data: $requestBody');
      print('Request body type: ${requestBody.runtimeType}');
      print('Request body keys: ${requestBody.keys.toList()}');
      
      final response = await _apiRepository.postApi(
        EndPoints.saveSaleInvoiceData,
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
      print('Error saving sale invoice data: $e');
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
