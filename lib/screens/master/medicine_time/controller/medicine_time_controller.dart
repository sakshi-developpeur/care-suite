import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/medicine_time_model.dart';
import '../service/medicine_time_service.dart';

class MedicineTimeController extends BaseController {
  final MedicineTimeService _service = MedicineTimeService();

  // Form controllers
  final medicineTimeController = TextEditingController();
  final descriptionController = TextEditingController();
  final searchController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Observable variables
  final RxList<MedicineTimeData> medicineTimeList = <MedicineTimeData>[].obs;
  final RxList<MedicineTimeData> filteredMedicineTimeList = <MedicineTimeData>[].obs;
  final RxString searchQuery = ''.obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<MedicineTimeData?> selectedMedicineTime = Rx<MedicineTimeData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchMedicineTimes();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    medicineTimeController.dispose();
    descriptionController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch medicine times from API
  Future<void> fetchMedicineTimes() async {
    try {
      setLoadingState(true);
      final response = await _service.getMedicineTimes();

      if (response != null && response.data != null) {
        medicineTimeList.value = response.data!;
        filteredMedicineTimeList.value = response.data!;
      } else {
        medicineTimeList.value = [];
        filteredMedicineTimeList.value = [];
      }
    } catch (e) {
      medicineTimeList.value = [];
      filteredMedicineTimeList.value = [];
      showErrorMessage(message: 'Failed to fetch medicine times');
    } finally {
      setLoadingState(false);
    }
  }

  // Validate medicine time
  String? validateMedicineTime(String? value) {
    if (value == null || value.isEmpty) {
      return 'Medicine time is required';
    }
    if (value.length < 2) {
      return 'Medicine time must be at least 2 characters';
    }
    return null;
  }

  // Validate description
  String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Description is required';
    }
    if (value.length < 2) {
      return 'Description must be at least 2 characters';
    }
    return null;
  }

  // Save new medicine time
  Future<void> saveMedicineTime() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      setLoadingState(true);
      
      final medicineTimeData = MedicineTimeData(
        medicineTimeMasterId: isEditMode.value ? selectedMedicineTime.value?.medicineTimeMasterId : 0,
        medicineTime: medicineTimeController.text.trim(),
        description: descriptionController.text.trim(),
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateMedicineTime(medicineTimeData);
      } else {
        success = await _service.saveMedicineTime(medicineTimeData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Medicine time updated successfully' 
            : 'Medicine time saved successfully'
        );
        _clearForm();
        // Refresh the list
        await fetchMedicineTimes();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update medicine time' 
            : 'Failed to save medicine time'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred while saving');
    } finally {
      setLoadingState(false);
    }
  }

  // Search medicine times
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredMedicineTimeList.value = medicineTimeList;
    } else {
      filteredMedicineTimeList.value = medicineTimeList.where((medicineTime) {
        return medicineTime.medicineTime!
            .toLowerCase()
            .contains(searchQuery.value.toLowerCase()) ||
            medicineTime.description!
                .toLowerCase()
                .contains(searchQuery.value.toLowerCase());
      }).toList();
    }
  }

  // Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredMedicineTimeList.value = medicineTimeList;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchMedicineTimes();
  }

  // Edit medicine time
  void editMedicineTime(MedicineTimeData medicineTime) {
    selectedMedicineTime.value = medicineTime;
    isEditMode.value = true;
    
    // Populate form with medicine time data
    medicineTimeController.text = medicineTime.medicineTime ?? '';
    descriptionController.text = medicineTime.description ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    medicineTimeController.clear();
    descriptionController.clear();
    isEditMode.value = false;
    selectedMedicineTime.value = null;
  }
}

