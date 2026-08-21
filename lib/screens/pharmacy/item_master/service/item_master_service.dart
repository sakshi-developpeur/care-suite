import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/item_master_model.dart';
import 'package:hms/data_model/medicine_category_model.dart';
import 'package:hms/data_model/company_model.dart';
import 'package:hms/data_model/hsn_model.dart';
import 'package:hms/data_model/tax_model.dart';

class ItemMasterService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Fetch all item master data
  Future<ItemMasterResponse?> getItemMasterData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getItemMasterData);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return ItemMasterResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching item master data: $e');
      return null;
    }
  }

  /// Fetch all medicine categories for dropdown
  Future<MedicineCategoryResponse?> getMedicineCategories() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getMedicineCategories);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return MedicineCategoryResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching medicine categories: $e');
      return null;
    }
  }

  /// Fetch all companies for dropdown
  Future<CompanyResponse?> getCompanies() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getCompanies);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return CompanyResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching companies: $e');
      return null;
    }
  }

  /// Fetch all HSN data for dropdown
  Future<HsnResponse?> getHsnData() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getHsnData);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return HsnResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching HSN data: $e');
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

  /// Save item master data
  Future<bool> saveItemMasterData(ItemMasterData itemMasterData) async {
    try {
      print('Saving item master data: ${itemMasterData.toJson()}');
      final response = await _apiRepository.postApi(
        EndPoints.saveItemMasterData,
        itemMasterData.toJson(),
      );
      print('Item master save response: ${response.statusCode}');
      print('Item master save response body: ${response.body}');
      return response.statusCode == 200;
    } catch (e) {
      print('Error saving item master data: $e');
      return false;
    }
  }

  /// Update item master data
  Future<bool> updateItemMasterData(ItemMasterData itemMasterData) async {
    try {
      print('Updating item master data: ${itemMasterData.toJson()}');
      final response = await _apiRepository.putApiCall(
        EndPoints.updateItemMasterData,
        itemMasterData.toJson(),
      );
      print('Item master update response: ${response.statusCode}');
      print('Item master update response body: ${response.body}');
      return response.statusCode == 200;
    } catch (e) {
      print('Error updating item master data: $e');
      return false;
    }
  }
}
