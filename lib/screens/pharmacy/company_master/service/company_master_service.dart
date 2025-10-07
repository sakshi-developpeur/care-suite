import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/company_model.dart';

class CompanyMasterService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all companies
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

  // Save new company
  Future<bool> saveCompany(CompanyData companyData) async {
    try {
      final response = await _apiRepository.postApi(
        EndPoints.saveCompany,
        companyData.toJson(),
      );

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving company: $e');
      return false;
    }
  }
}
