import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/diagnosis_master_model.dart';
import '../service/diagnosis_master_service.dart';

class DiagnosisMasterController extends BaseController {
  final DiagnosisMasterService _service = DiagnosisMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController diagnosisController = TextEditingController();
  final TextEditingController managementOperationController = TextEditingController();
  final TextEditingController adviceController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Data lists
  final RxList<DiagnosisMasterData> diagnosisMasterList = <DiagnosisMasterData>[].obs;
  final RxList<DiagnosisMasterData> filteredDiagnosisMasterList = <DiagnosisMasterData>[].obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<DiagnosisMasterData?> selectedDiagnosis = Rx<DiagnosisMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchDiagnosisMasterData();
  }

  @override
  void onClose() {
    diagnosisController.dispose();
    managementOperationController.dispose();
    adviceController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch diagnosis master data
  Future<void> fetchDiagnosisMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getDiagnosisMasterData();
      
      if (response != null && response.data != null) {
        diagnosisMasterList.value = response.data!;
        filteredDiagnosisMasterList.value = response.data!;
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to fetch diagnosis master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchDiagnosisMasterData();
  }

  // Search functionality
  void searchDiagnosisMaster(String query) {
    if (query.isEmpty) {
      filteredDiagnosisMasterList.value = diagnosisMasterList;
    } else {
      filteredDiagnosisMasterList.value = diagnosisMasterList
          .where((diagnosis) =>
              diagnosis.diagnosis?.toLowerCase().contains(query.toLowerCase()) == true ||
              diagnosis.managementOperation?.toLowerCase().contains(query.toLowerCase()) == true ||
              diagnosis.advice?.toLowerCase().contains(query.toLowerCase()) == true)
          .toList();
    }
  }

  // Validation methods
  String? validateDiagnosis(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter diagnosis name';
    }
    return null;
  }

  String? validateManagementOperation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter management/operation';
    }
    return null;
  }

  String? validateAdvice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter advice';
    }
    return null;
  }

  // Save Diagnosis Master
  Future<void> saveDiagnosisMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      final diagnosisMasterData = DiagnosisMasterData(
        diagnosisId: isEditMode.value ? selectedDiagnosis.value?.diagnosisId : null,
        diagnosis: diagnosisController.text.trim(),
        managementOperation: managementOperationController.text.trim(),
        advice: adviceController.text.trim(),
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateDiagnosisMaster(diagnosisMasterData);
      } else {
        success = await _service.saveDiagnosisMaster(diagnosisMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Diagnosis Master updated successfully' 
            : 'Diagnosis Master saved successfully'
        );
        _clearForm();
        await fetchDiagnosisMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Diagnosis Master' 
            : 'Failed to save Diagnosis Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit diagnosis master
  void editDiagnosisMaster(DiagnosisMasterData diagnosis) {
    selectedDiagnosis.value = diagnosis;
    isEditMode.value = true;
    
    // Populate form with diagnosis data
    diagnosisController.text = diagnosis.diagnosis ?? '';
    managementOperationController.text = diagnosis.managementOperation ?? '';
    adviceController.text = diagnosis.advice ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    diagnosisController.clear();
    managementOperationController.clear();
    adviceController.clear();
    isEditMode.value = false;
    selectedDiagnosis.value = null;
  }
}
