import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/test_type_master_model.dart';
import '../service/test_type_master_service.dart';

class TestTypeMasterController extends BaseController {
  final TestTypeMasterService _service = TestTypeMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController testTypeController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Data lists
  final RxList<TestTypeMasterData> testTypeMasterList = <TestTypeMasterData>[].obs;
  final RxList<TestTypeMasterData> filteredTestTypeMasterList = <TestTypeMasterData>[].obs;
  
  // Dropdown selection
  final RxString selectedStatus = 'Active'.obs;
  final RxString selectedDate = ''.obs;

  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<TestTypeMasterData?> selectedTestType = Rx<TestTypeMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchTestTypeMasterData();
  }

  @override
  void onClose() {
    testTypeController.dispose();
    descriptionController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch test type master data
  Future<void> fetchTestTypeMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getTestTypeMasterData();
      
      if (response != null && response.data != null) {
        testTypeMasterList.value = response.data!;
        filteredTestTypeMasterList.value = response.data!;
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to fetch test type master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchTestTypeMasterData();
  }

  // Search functionality
  void searchTestTypeMaster(String query) {
    if (query.isEmpty) {
      filteredTestTypeMasterList.value = testTypeMasterList;
    } else {
      filteredTestTypeMasterList.value = testTypeMasterList.where((testType) {
        final lowerCaseQuery = query.toLowerCase();
        return (testType.typeName?.toLowerCase().contains(lowerCaseQuery) ?? false) ||
               (testType.description?.toLowerCase().contains(lowerCaseQuery) ?? false);
      }).toList();
    }
  }

  // Validation methods
  String? validateTestType(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter test type name';
    }
    
    if (value.trim().length < 2) {
      return 'Test type name must be at least 2 characters';
    }
    
    return null;
  }

  String? validateDescription(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter description';
    }
    
    if (value.trim().length < 2) {
      return 'Description must be at least 2 characters';
    }
    
    return null;
  }

  String? validateDate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please select a date';
    }
    return null;
  }

  // Date picker
  Future<void> selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate.value.isNotEmpty 
          ? DateTime.tryParse(selectedDate.value) ?? DateTime.now()
          : DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Get.theme.primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      selectedDate.value = picked.toIso8601String().split('T')[0]; // Format as yyyy-mm-dd
    }
  }

  // Save Test Type Master
  Future<void> saveTestTypeMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      final testTypeMasterData = TestTypeMasterData(
        typeId: isEditMode.value ? selectedTestType.value?.typeId : null,
        typeName: testTypeController.text.trim(),
        description: descriptionController.text.trim(),
        active: selectedStatus.value == 'Active',
        entryDate: selectedDate.value,
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateTestTypeMaster(testTypeMasterData);
      } else {
        success = await _service.saveTestTypeMaster(testTypeMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Test Type Master updated successfully' 
            : 'Test Type Master saved successfully'
        );
        _clearForm();
        await fetchTestTypeMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Test Type Master' 
            : 'Failed to save Test Type Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit test type master
  void editTestTypeMaster(TestTypeMasterData testType) {
    selectedTestType.value = testType;
    isEditMode.value = true;
    
    // Populate form with test type data
    testTypeController.text = testType.typeName ?? '';
    descriptionController.text = testType.description ?? '';
    selectedStatus.value = testType.active == true ? 'Active' : 'Inactive';
    selectedDate.value = testType.entryDate ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    testTypeController.clear();
    descriptionController.clear();
    selectedStatus.value = 'Active';
    selectedDate.value = '';
    isEditMode.value = false;
    selectedTestType.value = null;
  }
}
