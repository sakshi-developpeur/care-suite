import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/opening_stock_model.dart';
import 'package:hms/data_model/company_model.dart';
import 'package:hms/data_model/item_master_model.dart';

class OpeningStockService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get all opening stock data
  Future<OpeningStockResponse> getOpeningStockData() async {
    try {
      print('Service: Fetching opening stock data');
      final response = await _apiRepository.getApi(EndPoints.getOpeningStockData);
      print('Service: Opening stock API response: ${response.body}');
      
      final result = OpeningStockResponse.fromJson(response.body);
      print('Service: Parsed opening stock response: ${result.status} - ${result.message}');
      return result;
    } catch (e) {
      print('Service: Error in getOpeningStockData: $e');
      throw Exception('Failed to fetch opening stock data: $e');
    }
  }

  /// Get all companies for dropdown
  Future<CompanyResponse> getCompanies() async {
    try {
      print('Service: Fetching companies data');
      final response = await _apiRepository.getApi(EndPoints.getCompanies);
      print('Service: Companies API response: ${response.body}');
      
      final result = CompanyResponse.fromJson(response.body);
      print('Service: Parsed companies response: ${result.status} - ${result.message}');
      return result;
    } catch (e) {
      print('Service: Error in getCompanies: $e');
      throw Exception('Failed to fetch companies data: $e');
    }
  }

  /// Get all items for dropdown
  Future<ItemMasterResponse> getItems() async {
    try {
      print('Service: Fetching items data');
      final response = await _apiRepository.getApi(EndPoints.getItemMasterData);
      print('Service: Items API response: ${response.body}');
      
      final result = ItemMasterResponse.fromJson(response.body);
      print('Service: Parsed items response: ${result.status} - ${result.message}');
      return result;
    } catch (e) {
      print('Service: Error in getItems: $e');
      throw Exception('Failed to fetch items data: $e');
    }
  }

  /// Save opening stock data
  Future<OpeningStockResponse> saveOpeningStockData(Map<String, dynamic> data) async {
    try {
      print('Service: Sending opening stock data to API: $data');
      final response = await _apiRepository.postApi(EndPoints.saveOpeningStockData, data);
      print('Service: Opening stock save API response body: ${response.body}');
      print('Service: Opening stock save API response status: ${response.statusCode}');
      
      final result = OpeningStockResponse.fromJson(response.body);
      print('Service: Parsed save response: ${result.status} - ${result.message}');
      return result;
    } catch (e) {
      print('Service: Error in saveOpeningStockData: $e');
      throw Exception('Failed to save opening stock data: $e');
    }
  }
}
