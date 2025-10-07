import 'package:get/get.dart';
import 'package:hms/app_manager/user_data.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/routes/app_routes.dart';

class SplashController extends BaseController {
  @override
  void onInit() {
    super.onInit();
    _initializeApp();
  }

  void _initializeApp() async {
    // Wait for 3 seconds as requested
    await Future.delayed(const Duration(seconds: 3));

    // Check authentication status
    _checkAuthenticationStatus();
  }

  void _checkAuthenticationStatus() {
    try {
      // Check if user has valid login data
      final loginData = UserData().getLoginData;

      // Check if user ID exists (not null/empty)
      if (loginData.accessToken != null && loginData.accessToken!.isNotEmpty) {
        // User is logged in, navigate to dashboard
        Get.offAllNamed(AppRoutes.dashboard);
      } else {
        // User is not logged in, navigate to login page
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      // Error occurred or no login data found, navigate to login
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
