import 'package:get/get.dart';
import 'package:hms/app_manager/getx_snackbar.dart';

mixin ApiHelperMixin {
  final RxBool _isLoading = false.obs;

  void setLoadingState(bool loading) {
    _isLoading.value = loading;
  }

  bool get isLoading => _isLoading.value;

  void showErrorMessage({String title = "Error", required String message}) {
    Get.showSnackbar(Ui.ErrorSnackBar(title: title, message: message));
  }

  void showSuccessMessage({String title = "Success", required String message}) {
    Get.showSnackbar(Ui.SuccessSnackBar(title: title, message: message));
  }
}
