import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/purchase_invoice_model.dart';

class PurchaseInvoiceService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all purchase invoice data
  Future<PurchaseInvoiceResponse?> getPurchaseInvoiceData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getPurchaseInvoiceData);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return PurchaseInvoiceResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching purchase invoice data: ₹e');
      return null;
    }
  }

  // Get all supplier data for dropdown
  Future<SupplierResponse?> getSupplierData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getSupplierData);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return SupplierResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching supplier data: ₹e');
      return null;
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
      print('Error fetching tax data: ₹e');
      return null;
    }
  }

  // Save new purchase invoice data
  Future<bool> savePurchaseInvoiceData(PurchaseInvoiceData purchaseInvoiceData) async {
    try {
      final requestBody = purchaseInvoiceData.toJson();
      print('Sending purchase invoice data: ₹requestBody');
      print('Request body type: ₹{requestBody.runtimeType}');
      print('Request body keys: ₹{requestBody.keys.toList()}');
      
      final response = await _apiRepository.postApi(
        EndPoints.savePurchaseInvoiceData,
        requestBody,
      );

      print('Response status: ₹{response.statusCode}');
      print('Response body: ₹{response.body}');
      print('Response body type: ₹{response.body.runtimeType}');

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving purchase invoice data: ₹e');
      return false;
    }
  }
}
