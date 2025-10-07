import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/medicine_category_model.dart';

class CategoryMasterService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all medicine categories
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

  // Save new medicine category
  Future<bool> saveMedicineCategory(MedicineCategoryData categoryData) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.saveMedicineCategory,
        categoryData.toJson(),
      );

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving medicine category: $e');
      return false;
    }
  }
}
