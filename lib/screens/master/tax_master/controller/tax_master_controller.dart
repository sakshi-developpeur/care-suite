import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/tax_master_model.dart';
import '../service/tax_master_service.dart';

class TaxMasterController extends BaseController {
  final TaxMasterService _service = TaxMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController taxController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Data lists
  final RxList<TaxMasterData> taxMasterList = <TaxMasterData>[].obs;
  final RxList<TaxMasterData> filteredTaxMasterList = <TaxMasterData>[].obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<TaxMasterData?> selectedTax = Rx<TaxMasterData?>(null);
  final RxString selectedStatus = 'Active'.obs;

  // Status options
  final List<String> statusOptions = ['Active', 'Inactive'];

  @override
  void onInit() {
    super.onInit();
    fetchTaxMasterData();
  }

  @override
  void onClose() {
    taxController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch tax master data
  Future<void> fetchTaxMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getTaxMasterData();
      
      if (response != null && response.data != null) {
        taxMasterList.value = response.data!;
        filteredTaxMasterList.value = response.data!;
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to fetch tax master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchTaxMasterData();
  }

  // Search functionality
  void searchTaxMaster(String query) {
    if (query.isEmpty) {
      filteredTaxMasterList.value = taxMasterList;
    } else {
      filteredTaxMasterList.value = taxMasterList
          .where((tax) =>
              tax.tax.toString().contains(query) ||
              tax.status?.toLowerCase().contains(query.toLowerCase()) == true)
          .toList();
    }
  }

  // Validation methods
  String? validateTax(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter tax percentage';
    }
    
    final taxValue = int.tryParse(value);
    if (taxValue == null) {
      return 'Please enter a valid number';
    }
    
    if (taxValue < 0 || taxValue > 100) {
      return 'Tax percentage must be between 0 and 100';
    }
    
    return null;
  }

  String? validateStatus(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please select status';
    }
    return null;
  }

  // Save Tax Master
  Future<void> saveTaxMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      final taxMasterData = TaxMasterData(
        taxId: isEditMode.value ? selectedTax.value?.taxId : null,
        tax: int.tryParse(taxController.text.trim()),
        status: selectedStatus.value,
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateTaxMaster(taxMasterData);
      } else {
        success = await _service.saveTaxMaster(taxMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Tax Master updated successfully' 
            : 'Tax Master saved successfully'
        );
        _clearForm();
        await fetchTaxMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Tax Master' 
            : 'Failed to save Tax Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit tax master
  void editTaxMaster(TaxMasterData tax) {
    selectedTax.value = tax;
    isEditMode.value = true;
    
    // Populate form with tax data
    taxController.text = tax.tax?.toString() ?? '';
    selectedStatus.value = tax.status ?? 'Active';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    taxController.clear();
    selectedStatus.value = 'Active';
    isEditMode.value = false;
    selectedTax.value = null;
  }
}
