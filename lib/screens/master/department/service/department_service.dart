import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/department_model.dart';

class DepartmentService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all departments
  Future<DepartmentResponse?> getDepartments() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getDepartmentData);

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return DepartmentResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching departments: $e');
      return null;
    }
  }

  // Save new department
  Future<bool> saveDepartment(DepartmentData departmentData) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.saveDepartmentData,
        departmentData.toJson(),
      );

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving department: $e');
      return false;
    }
  }

  // Update existing department
  Future<bool> updateDepartment(DepartmentData departmentData) async {
    try {
      final response = await _apiRepository.putApiCall(
        EndPoints.updateDepartmentData,
        departmentData.toJson(),
      );

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error updating department: $e');
      return false;
    }
  }
}
