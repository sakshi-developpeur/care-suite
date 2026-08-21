import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/ambulance_master_model.dart';
import '../service/ambulance_master_service.dart';

class AmbulanceMasterController extends BaseController {
  final AmbulanceMasterService _service = AmbulanceMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController ambulanceNumberController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Data lists
  final RxList<AmbulanceMasterData> ambulanceMasterList = <AmbulanceMasterData>[].obs;
  final RxList<AmbulanceMasterData> filteredAmbulanceMasterList = <AmbulanceMasterData>[].obs;
  final RxList<DriverData> driverList = <DriverData>[].obs;
  
  // Dropdown selection
  final RxInt selectedDriverId = 0.obs;
  final RxString selectedDriverName = ''.obs;
  final RxString selectedDate = ''.obs;

  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<AmbulanceMasterData?> selectedAmbulance = Rx<AmbulanceMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchAmbulanceMasterData();
    fetchAllDrivers();
  }

  @override
  void onClose() {
    ambulanceNumberController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch ambulance master data
  Future<void> fetchAmbulanceMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getAmbulanceMasterData();
      
      if (response != null && response.data != null) {
        ambulanceMasterList.value = response.data!;
        filteredAmbulanceMasterList.value = response.data!;
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to fetch ambulance master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Fetch all drivers for dropdown
  Future<void> fetchAllDrivers() async {
    try {
      final response = await _service.getAllDrivers();
      if (response != null && response.data != null) {
        driverList.value = response.data!;
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to fetch drivers: $e');
    }
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchAmbulanceMasterData();
    await fetchAllDrivers();
  }

  // Search functionality
  void searchAmbulanceMaster(String query) {
    if (query.isEmpty) {
      filteredAmbulanceMasterList.value = ambulanceMasterList;
    } else {
      filteredAmbulanceMasterList.value = ambulanceMasterList.where((ambulance) {
        final lowerCaseQuery = query.toLowerCase();
        return (ambulance.ambulanceNumber?.toLowerCase().contains(lowerCaseQuery) ?? false) ||
               (ambulance.empName?.toLowerCase().contains(lowerCaseQuery) ?? false);
      }).toList();
    }
  }

  // Validation methods
  String? validateAmbulanceNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter ambulance number';
    }
    
    if (value.trim().length < 1) {
      return 'Ambulance number must be at least 1 character';
    }
    
    return null;
  }

  String? validateDriver(String? value) {
    if (value == null || value.isEmpty || selectedDriverId.value == 0) {
      return 'Please select a driver';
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

  // Save Ambulance Master
  Future<void> saveAmbulanceMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      final ambulanceMasterData = AmbulanceMasterData(
        ambulanceId: isEditMode.value ? selectedAmbulance.value?.ambulanceId : null,
        ambulanceNumber: ambulanceNumberController.text.trim(),
        ambulanceStatus: true, // Default to active
        createDate: selectedDate.value,
        empCode: selectedDriverId.value,
        empName: driverList.firstWhereOrNull((driver) => driver.empCode == selectedDriverId.value)?.empName,
        empMobile: driverList.firstWhereOrNull((driver) => driver.empCode == selectedDriverId.value)?.empMobile,
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateAmbulanceMaster(ambulanceMasterData);
      } else {
        success = await _service.saveAmbulanceMaster(ambulanceMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Ambulance Master updated successfully' 
            : 'Ambulance Master saved successfully'
        );
        _clearForm();
        await fetchAmbulanceMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Ambulance Master' 
            : 'Failed to save Ambulance Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit ambulance master
  void editAmbulanceMaster(AmbulanceMasterData ambulance) {
    selectedAmbulance.value = ambulance;
    isEditMode.value = true;
    
    // Populate form with ambulance data
    ambulanceNumberController.text = ambulance.ambulanceNumber ?? '';
    selectedDriverId.value = ambulance.empCode ?? 0;
    selectedDriverName.value = ambulance.empName ?? '';
    selectedDate.value = ambulance.createDate ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    ambulanceNumberController.clear();
    selectedDriverId.value = 0;
    selectedDriverName.value = '';
    selectedDate.value = '';
    isEditMode.value = false;
    selectedAmbulance.value = null;
  }
}
