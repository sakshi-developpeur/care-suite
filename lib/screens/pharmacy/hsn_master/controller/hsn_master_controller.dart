import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/hsn_model.dart';
import '../service/hsn_master_service.dart';

class HsnMasterController extends BaseController {
  final HsnMasterService _service = HsnMasterService();

  // Form controllers
  final hsnCodeController = TextEditingController();
  final hsnNameController = TextEditingController();
  final hsnShortNameController = TextEditingController();
  final searchController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Observable variables
  final RxList<HsnData> hsnList = <HsnData>[].obs;
  final RxList<HsnData> filteredHsnList = <HsnData>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHsnData();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    hsnCodeController.dispose();
    hsnNameController.dispose();
    hsnShortNameController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch HSN data from API
  Future<void> fetchHsnData() async {
    try {
      setLoadingState(true);
      final response = await _service.getHsnData();

      if (response != null && response.data != null) {
        hsnList.value = response.data!;
        filteredHsnList.value = response.data!;
      } else {
        hsnList.value = [];
        filteredHsnList.value = [];
      }
    } catch (e) {
      hsnList.value = [];
      filteredHsnList.value = [];
      showErrorMessage(message: 'Failed to fetch HSN data');
    } finally {
      setLoadingState(false);
    }
  }

  // Validate HSN code
  String? validateHsnCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'HSN/SAC No is required';
    }
    if (value.length < 2) {
      return 'HSN/SAC No must be at least 2 characters';
    }
    return null;
  }

  // Validate HSN name
  String? validateHsnName(String? value) {
    if (value == null || value.isEmpty) {
      return 'HSN Name is required';
    }
    if (value.length < 2) {
      return 'HSN Name must be at least 2 characters';
    }
    return null;
  }

  // Validate HSN short name
  String? validateHsnShortName(String? value) {
    if (value == null || value.isEmpty) {
      return 'HSN Short Name is required';
    }
    if (value.length < 2) {
      return 'HSN Short Name must be at least 2 characters';
    }
    return null;
  }

  // Save new HSN data
  Future<void> saveHsnData() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      setLoadingState(true);
      
      final hsnData = HsnData(
        hsnIdLong: 0, // New HSN
        hsnCodeString: hsnCodeController.text.trim(),
        hsnNameString: hsnNameController.text.trim(),
        hsnShortNameString: hsnShortNameController.text.trim(),
      );

      final success = await _service.saveHsnData(hsnData);

      if (success) {
        showSuccessMessage(message: 'HSN data saved successfully');
        _clearForm();
        // Refresh the list
        await fetchHsnData();
      } else {
        showErrorMessage(message: 'Failed to save HSN data');
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred while saving');
    } finally {
      setLoadingState(false);
    }
  }

  // Clear form
  void _clearForm() {
    hsnCodeController.clear();
    hsnNameController.clear();
    hsnShortNameController.clear();
  }

  // Search HSN data
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredHsnList.value = hsnList;
    } else {
      filteredHsnList.value = hsnList.where((hsn) {
        return (hsn.hsnCodeString?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (hsn.hsnNameString?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (hsn.hsnShortNameString?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false);
      }).toList();
    }
  }

  // Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredHsnList.value = hsnList;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchHsnData();
  }
}
