import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/data_model/salt_master_model.dart';
import 'package:hms/screens/pharmacy/salt_master/service/salt_master_service.dart';

class SaltMasterController extends GetxController {
  final SaltMasterService _saltMasterService = Get.find<SaltMasterService>();

  // Controllers
  final saltNameController = TextEditingController();
  final searchController = TextEditingController();

  // Observable variables
  final RxList<SaltMasterData> saltMasterList = <SaltMasterData>[].obs;
  final RxList<SaltMasterData> filteredSaltMasterList = <SaltMasterData>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;
  final RxString searchQuery = ''.obs;
  final RxBool isEditMode = false.obs;
  final Rx<SaltMasterData?> selectedSalt = Rx<SaltMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchSaltMasterData();
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    saltNameController.dispose();
    searchController.dispose();
    super.onClose();
  }

  /// Fetch salt master data from API
  Future<void> fetchSaltMasterData() async {
    try {
      isLoading.value = true;
      final response = await _saltMasterService.getSaltMasterData();
      if (response.status == 200 && response.data != null) {
        saltMasterList.value = response.data ?? [];
        filteredSaltMasterList.value = saltMasterList;
      } else {
        Get.snackbar(
          'Error',
          response.message ?? 'Failed to fetch salt master data',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to fetch salt master data: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Save salt master data
  Future<void> saveSaltMaster() async {
    if (!_validateForm()) return;

    try {
      isSaving.value = true;
      final data = {
        'saltNameString': saltNameController.text.trim(),
      };

      // Add saltmasterIdLong for update
      if (isEditMode.value && selectedSalt.value?.saltmasterIdLong != null) {
        data['saltmasterIdLong'] = selectedSalt.value!.saltmasterIdLong.toString();
      }

      print('Saving salt data: $data');
      SaltMasterResponse response;
      if (isEditMode.value) {
        response = await _saltMasterService.updateSaltMasterData(data);
      } else {
        response = await _saltMasterService.saveSaltMasterData(data);
      }
      print('Save response: ${response.status} - ${response.message}');
      
      if (response.status == 200) {
        Get.snackbar(
          'Success',
          isEditMode.value ? 'Salt updated successfully' : 'Salt is added successfully',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
        _clearForm();
        fetchSaltMasterData(); // Refresh the list
      } else {
        Get.snackbar(
          'Error',
          response.message ?? 'Failed to save salt master data',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('Error saving salt master: $e');
      Get.snackbar(
        'Error',
        'Failed to save salt master data: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isSaving.value = false;
    }
  }

  /// Validate form
  bool _validateForm() {
    if (saltNameController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please enter salt name',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  /// Clear form
  void _clearForm() {
    saltNameController.clear();
    isEditMode.value = false;
    selectedSalt.value = null;
  }

  /// Edit salt
  void editSalt(SaltMasterData salt) {
    selectedSalt.value = salt;
    isEditMode.value = true;
    
    // Populate form with salt data
    saltNameController.text = salt.saltNameString ?? '';
  }

  /// Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  /// Search functionality
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredSaltMasterList.value = saltMasterList;
    } else {
      filteredSaltMasterList.value = saltMasterList
          .where((salt) =>
              (salt.saltNameString ?? '')
                  .toLowerCase()
                  .contains(searchQuery.value.toLowerCase()))
          .toList();
    }
  }

  /// Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredSaltMasterList.value = saltMasterList;
  }

  /// Refresh data
  Future<void> refreshData() async {
    await fetchSaltMasterData();
  }
}
