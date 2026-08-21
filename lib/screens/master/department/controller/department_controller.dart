import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/department_model.dart';
import '../service/department_service.dart';

class DepartmentController extends BaseController {
  final DepartmentService _service = DepartmentService();

  // Form controllers
  final gradeController = TextEditingController();
  final departmentNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final searchController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Observable variables
  final RxList<DepartmentData> departmentList = <DepartmentData>[].obs;
  final RxList<DepartmentData> filteredDepartmentList = <DepartmentData>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedGrade = ''.obs;
  final RxBool isEditMode = false.obs;
  final Rx<DepartmentData?> selectedDepartment = Rx<DepartmentData?>(null);

  // Grade options
  final List<String> gradeOptions = ['A', 'B', 'C', 'D', 'E'];

  @override
  void onInit() {
    super.onInit();
    fetchDepartments();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    gradeController.dispose();
    departmentNameController.dispose();
    descriptionController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch departments from API
  Future<void> fetchDepartments() async {
    try {
      setLoadingState(true);
      final response = await _service.getDepartments();

      if (response != null && response.data != null) {
        departmentList.value = response.data!;
        filteredDepartmentList.value = response.data!;
      } else {
        departmentList.value = [];
        filteredDepartmentList.value = [];
      }
    } catch (e) {
      departmentList.value = [];
      filteredDepartmentList.value = [];
      showErrorMessage(message: 'Failed to fetch departments');
    } finally {
      setLoadingState(false);
    }
  }

  // Validate grade
  String? validateGrade(String? value) {
    if (value == null || value.isEmpty) {
      return 'Grade is required';
    }
    return null;
  }

  // Validate department name
  String? validateDepartmentName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Department name is required';
    }
    if (value.length < 2) {
      return 'Department name must be at least 2 characters';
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

  // Save new department
  Future<void> saveDepartment() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      setLoadingState(true);
      
      final departmentData = DepartmentData(
        deptId: isEditMode.value ? selectedDepartment.value?.deptId : 0,
        grade: selectedGrade.value,
        depName: departmentNameController.text.trim(),
        description: descriptionController.text.trim(),
        isActive: true,
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateDepartment(departmentData);
      } else {
        success = await _service.saveDepartment(departmentData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Department updated successfully' 
            : 'Department saved successfully'
        );
        _clearForm();
        // Refresh the list
        await fetchDepartments();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update department' 
            : 'Failed to save department'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred while saving');
    } finally {
      setLoadingState(false);
    }
  }

  // Clear form
  void _clearForm() {
    gradeController.clear();
    departmentNameController.clear();
    descriptionController.clear();
    selectedGrade.value = '';
    isEditMode.value = false;
    selectedDepartment.value = null;
  }

  // Edit department
  void editDepartment(DepartmentData department) {
    selectedDepartment.value = department;
    isEditMode.value = true;
    
    // Populate form with department data
    gradeController.text = department.grade ?? '';
    departmentNameController.text = department.depName ?? '';
    descriptionController.text = department.description ?? '';
    selectedGrade.value = department.grade ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Search departments
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredDepartmentList.value = departmentList;
    } else {
      filteredDepartmentList.value = departmentList.where((department) {
        return department.depName!
            .toLowerCase()
            .contains(searchQuery.value.toLowerCase()) ||
            department.description!
                .toLowerCase()
                .contains(searchQuery.value.toLowerCase());
      }).toList();
    }
  }

  // Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredDepartmentList.value = departmentList;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchDepartments();
  }
}
