import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/insurance_master_model.dart';
import '../service/insurance_master_service.dart';

class InsuranceMasterController extends BaseController {
  final InsuranceMasterService _service = InsuranceMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController insuranceNameController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Data lists
  final RxList<InsuranceMasterData> insuranceMasterList = <InsuranceMasterData>[].obs;
  final RxList<InsuranceMasterData> filteredInsuranceMasterList = <InsuranceMasterData>[].obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<InsuranceMasterData?> selectedInsurance = Rx<InsuranceMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchInsuranceMasterData();
  }

  @override
  void onClose() {
    insuranceNameController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch insurance master data
  Future<void> fetchInsuranceMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getInsuranceMasterData();
      
      if (response != null && response.data != null) {
        insuranceMasterList.value = response.data!;
        filteredInsuranceMasterList.value = response.data!;
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to fetch insurance master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchInsuranceMasterData();
  }

  // Search functionality
  void searchInsuranceMaster(String query) {
    if (query.isEmpty) {
      filteredInsuranceMasterList.value = insuranceMasterList;
    } else {
      filteredInsuranceMasterList.value = insuranceMasterList
          .where((insurance) =>
              insurance.insuranceCompnyName?.toLowerCase().contains(query.toLowerCase()) == true)
          .toList();
    }
  }

  // Validation methods
  String? validateInsuranceName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter insurance company name';
    }
    
    if (value.trim().length < 2) {
      return 'Insurance name must be at least 2 characters';
    }
    
    return null;
  }

  // Save Insurance Master
  Future<void> saveInsuranceMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      final insuranceMasterData = InsuranceMasterData(
        insuranceId: isEditMode.value ? selectedInsurance.value?.insuranceId : null,
        insuranceCompnyName: insuranceNameController.text.trim(),
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateInsuranceMaster(insuranceMasterData);
      } else {
        success = await _service.saveInsuranceMaster(insuranceMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Insurance Master updated successfully' 
            : 'Insurance Master saved successfully'
        );
        _clearForm();
        await fetchInsuranceMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Insurance Master' 
            : 'Failed to save Insurance Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit insurance master
  void editInsuranceMaster(InsuranceMasterData insurance) {
    selectedInsurance.value = insurance;
    isEditMode.value = true;
    
    // Populate form with insurance data
    insuranceNameController.text = insurance.insuranceCompnyName ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    insuranceNameController.clear();
    isEditMode.value = false;
    selectedInsurance.value = null;
  }
}
