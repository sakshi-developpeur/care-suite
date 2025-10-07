import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/app_manager/progressDialog.dart';
import 'package:hms/app_manager/user_data.dart';
import 'package:hms/core/base/api_helper_mixin.dart';
import 'package:hms/core/base/navigation_service.dart';

class AuthService with ApiHelperMixin, NavigationService {
  late ApiRepository _repository;

  AuthService() {
    _repository = Get.find<ApiRepository>();
  }

  Future<bool> login(String email, String password) async {
    try {
      ProgressDialogue().show();
      var body = {'email': email, 'password': password};

      final response = await _repository.postApi(EndPoints.login, body);

      // Check if response is successful (status code 200)
      if (response.statusCode == 200 && response.body['status'] == 200) {
        final responseData = response.body;
        // if (responseData['status'] == 200) {
        // Successful login

        // Save user data to local storage
        await _saveUserData(responseData['data']);

        return true;
      } else {
        // Handle different status codes
        return false;
      }
    } catch (e) {
      // Handle network errors and exceptions
      ProgressDialogue().hide();
      showErrorMessage(message: e.toString());
      return false;
    }
  }

  // Save user data to local storage
  Future<void> _saveUserData(Map<String, dynamic> responseData) async {
    // Normalize API response to our LoginModel expectations
    final normalized = {
      'accessToken': responseData['accessToken'],
      'tokenType': responseData['tokenType'],
      // Ensure role saved in Capital format as requested
      'role': (responseData['role']?.toString() ?? 'user').toString().toUpperCase(),
      // Map userId -> id expected by LoginModel
      'id': responseData['userId'] ?? responseData['id'],
      'name': responseData['name'],
      'userName': responseData['userName'],
      'email': responseData['email'],
    };
    UserData().addLoginData(normalized);
  }
}
