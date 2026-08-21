import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/data_model/doctor_model.dart';

class DoctorService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  // Get all doctors
  Future<DoctorResponse?> getDoctors() async {
    try {
      final response = await _apiRepository.getApi(EndPoints.getDoctorData);
      
      if (response.statusCode == 200 && response.body['status'] == 200) {
        return DoctorResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching doctors: $e');
      return null;
    }
  }

  // Get departments by grade
  Future<DepartmentResponse?> getDepartmentsByGrade(String grade) async {
    try {
      final response = await _apiRepository.getApi(
        '${EndPoints.getDepartmentByGrade}?grade=$grade',
      );
      
      if (response.statusCode == 200 && response.body['status'] == 200) {
        return DepartmentResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error fetching departments: $e');
      return null;
    }
  }

  // Save new doctor
  Future<bool> saveDoctor(DoctorData doctorData) async {
    try {
      // Convert dates from yy-mm-dd to yyyy-mm-dd format
      String formatDate(String? date) {
        if (date == null || date.isEmpty) return '';
        if (date.length == 8 && date.contains('-')) {
          // Convert from yy-mm-dd to yyyy-mm-dd
          final parts = date.split('-');
          if (parts.length == 3) {
            final year = '20${parts[0]}';
            final month = parts[1].padLeft(2, '0');
            final day = parts[2].padLeft(2, '0');
            return '$year-$month-$day';
          }
        }
        return date;
      }

      // Capitalize gender
      String capitalizeGender(String? gender) {
        if (gender == null || gender.isEmpty) return '';
        return gender.toLowerCase() == 'male' ? 'Male' : 
               gender.toLowerCase() == 'female' ? 'Female' : 
               gender.toLowerCase() == 'other' ? 'Other' : gender;
      }

      // Create the exact data structure that the server expects
      final requestData = {
        'drId': doctorData.drId ?? 0,
        'deptId': doctorData.deptId ?? 0,
        'doctorRegNo': doctorData.doctorRegNo ?? '',
        'drName': doctorData.drName ?? '',
        'gender': capitalizeGender(doctorData.gender),
        'age': doctorData.age ?? 0,
        'address': doctorData.address ?? '',
        'contactNo': doctorData.contactNo ?? '',
        'licenceNo': doctorData.licenceNo ?? '',
        'doctorSpecialization': doctorData.doctorSpecialization ?? '',
        'qualification': doctorData.qualification ?? [],
        'consultancyCharge': doctorData.consultancyCharge ?? 0.0,
        'doctorCharge': doctorData.doctorCharge ?? 0.0,
        'joiningDt': formatDate(doctorData.joiningDt),
        'relievingDt': doctorData.relievingDt != null ? formatDate(doctorData.relievingDt) : null,
        'depName': doctorData.depName,
      };
      
      print('Saving doctor data: $requestData');
      
      final response = await _apiRepository.postApi(
        EndPoints.saveDoctorData,
        requestData,
      );

      print('Doctor save response status: ${response.statusCode}');
      print('Doctor save response body: ${response.body}');

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error saving doctor: $e');
      return false;
    }
  }

  // Update existing doctor
  Future<bool> updateDoctor(DoctorData doctorData) async {
    try {
      final response = await _apiRepository.putApiCall(
        EndPoints.updateDoctorData,
        doctorData.toJson(),
        query: {'doctorId': doctorData.drId.toString()},
      );

      if (response.statusCode == 200 && response.body['status'] == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print('Error updating doctor: $e');
      return false;
    }
  }
}
