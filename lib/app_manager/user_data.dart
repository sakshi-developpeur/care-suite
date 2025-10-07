import 'package:get_storage/get_storage.dart';
import 'package:hms/data_model/login_model.dart';

import '../core/base/baseController.dart';
import '../core/routes/app_routes.dart';

class UserData extends BaseController {
  final loginData = GetStorage('loginData');

  var setOnboardingVal = GetStorage('onboardingVal');
  final baseUrl = GetStorage('baseUrl');

  LoginModel get getLoginData =>
      LoginModel.fromJson(loginData.read('loginData') ?? {});

  String? get getBaseUrl => baseUrl.read('baseUrl');

  void addLoginData(dynamic val) async {
    await loginData.write('loginData', val);
    update();
  }

  void setBaseUrl(dynamic val) async {
    await baseUrl.write('baseUrl', val);
    update();
  }

  setOnboardingScreen(dynamic val) async {
    await setOnboardingVal.write('onboardingVal', val);
    update();
  }

  int? get getOnboardingVal => setOnboardingVal.read('onboardingVal') ?? 0;

  void removeUserData() async {
    await loginData.remove('loginData');
    await baseUrl.remove('baseUrl');
    pushAndRemoveUntil(AppRoutes.login);
    update();
  }
}
