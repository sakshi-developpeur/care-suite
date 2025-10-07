import 'package:get/get.dart';
import 'package:hms/apihelper/api_provider/end_points.dart';
import 'package:hms/apihelper/repositories/apirepository.dart';
import 'package:hms/core/base/api_helper_mixin.dart';
import 'package:hms/core/base/navigation_service.dart';

class SignupService with ApiHelperMixin, NavigationService {
  late ApiRepository _repository;

  SignupService() {
    _repository = Get.find<ApiRepository>();
  }

  Future<bool> signup(signupData) async {
    try {
      setLoadingState(true);

      final response = await _repository.postApi(EndPoints.signUp, signupData);

      // Check if response is successful (status code 200)
      if (response.statusCode == 200) {
        // Successful registration
        setLoadingState(false);
        showSuccessMessage(message: 'Registration successful');
        return true;
      } else {
        // Handle different status codes
        setLoadingState(false);
        final responseData = response.body;
        final errorMessage =
            responseData['data'] ??
            responseData['message'] ??
            'Registration failed';
        showErrorMessage(message: errorMessage);
        return false;
      }
    } catch (e) {
      setLoadingState(false);
      // Handle network errors and exceptions
      showErrorMessage(message: "Registration failed");
      return false;
    }
  }
}
