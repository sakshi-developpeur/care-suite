import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/company_model.dart';
import '../service/company_master_service.dart';

class CompanyMasterController extends BaseController {
  final CompanyMasterService _service = CompanyMasterService();

  // Form controllers
  final companyNameController = TextEditingController();
  final searchController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Observable variables
  final RxList<CompanyData> companyList = <CompanyData>[].obs;
  final RxList<CompanyData> filteredCompanyList = <CompanyData>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCompanies();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    companyNameController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch companies from API
  Future<void> fetchCompanies() async {
    try {
      setLoadingState(true);
      final response = await _service.getCompanies();

      if (response != null && response.data != null) {
        companyList.value = response.data!;
        filteredCompanyList.value = response.data!;
      } else {
        companyList.value = [];
        filteredCompanyList.value = [];
      }
    } catch (e) {
      companyList.value = [];
      filteredCompanyList.value = [];
      showErrorMessage(message: 'Failed to fetch companies');
    } finally {
      setLoadingState(false);
    }
  }

  // Validate company name
  String? validateCompanyName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Company name is required';
    }
    if (value.length < 2) {
      return 'Company name must be at least 2 characters';
    }
    return null;
  }

  // Save new company
  Future<void> saveCompany() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      setLoadingState(true);
      
      final companyData = CompanyData(
        companyId: 0, // New company
        companyName: companyNameController.text.trim(),
      );

      final success = await _service.saveCompany(companyData);

      if (success) {
        showSuccessMessage(message: 'Company saved successfully');
        companyNameController.clear();
        // Refresh the list
        await fetchCompanies();
      } else {
        showErrorMessage(message: 'Failed to save company');
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred while saving');
    } finally {
      setLoadingState(false);
    }
  }

  // Search companies
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredCompanyList.value = companyList;
    } else {
      filteredCompanyList.value = companyList.where((company) {
        return company.companyName!
            .toLowerCase()
            .contains(searchQuery.value.toLowerCase());
      }).toList();
    }
  }

  // Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredCompanyList.value = companyList;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchCompanies();
  }
}
