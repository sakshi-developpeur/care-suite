import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/supplier_model.dart';
import '../service/supplier_master_service.dart';

class SupplierMasterController extends BaseController {
  final SupplierMasterService _service = SupplierMasterService();

  // Form controllers
  final supplierNameController = TextEditingController();
  final addressController = TextEditingController();
  final phoneNoController = TextEditingController();
  final pinCodeController = TextEditingController();
  final cityController = TextEditingController();
  final openBalanceController = TextEditingController();
  final dateController = TextEditingController();
  final gstINController = TextEditingController();
  final accountNoController = TextEditingController();
  final ifscCodeController = TextEditingController();
  final bankNameController = TextEditingController();
  final searchController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Observable variables
  final RxList<SupplierData> supplierList = <SupplierData>[].obs;
  final RxList<SupplierData> filteredSupplierList = <SupplierData>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isEditMode = false.obs;
  final Rx<SupplierData?> selectedSupplier = Rx<SupplierData?>(null);

  // Dropdown values
  final RxString selectedState = ''.obs;
  final RxString selectedPaymentMethod = ''.obs;
  final RxString selectedSupplierType = ''.obs;

  // Dropdown options
  final List<String> states = [
    "Andhra Pradesh", "Arunachal Pradesh", "Assam", "Bihar", "Chhattisgarh",
    "Goa", "Gujarat", "Haryana", "Himachal Pradesh", "Jharkhand", "Karnataka",
    "Kerala", "Madhya Pradesh", "Maharashtra", "Manipur", "Meghalaya",
    "Mizoram", "Nagaland", "Odisha", "Punjab", "Rajasthan",
    "Sikkim", "Tamil Nadu", "Telangana", "Tripura", "Uttar Pradesh",
    "Uttarakhand", "West Bengal", "Andaman and Nicobar Islands", "Chandigarh",
    "Dadra and Nagar Haveli and Daman and Diu", "Lakshadweep",
    "Delhi", "Puducherry", "Ladakh", "Jammu and Kashmir"
  ];

  final List<String> paymentMethods = ['Cash', 'Online'];
  final List<String> supplierTypes = ['Whole', 'Retailer'];

  @override
  void onInit() {
    super.onInit();
    fetchSupplierData();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
    // Set default values
    openBalanceController.text = '0';
    dateController.text = _getCurrentDate();
  }

  @override
  void onClose() {
    supplierNameController.dispose();
    addressController.dispose();
    phoneNoController.dispose();
    pinCodeController.dispose();
    cityController.dispose();
    openBalanceController.dispose();
    dateController.dispose();
    gstINController.dispose();
    accountNoController.dispose();
    ifscCodeController.dispose();
    bankNameController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Get current date in yyyy-mm-dd format (API format)
  String _getCurrentDate() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  // Fetch supplier data from API
  Future<void> fetchSupplierData() async {
    try {
      setLoadingState(true);
      final response = await _service.getSupplierData();

      if (response != null && response.data != null) {
        supplierList.value = response.data!;
        filteredSupplierList.value = response.data!;
      } else {
        supplierList.value = [];
        filteredSupplierList.value = [];
      }
    } catch (e) {
      supplierList.value = [];
      filteredSupplierList.value = [];
      showErrorMessage(message: 'Failed to fetch supplier data');
    } finally {
      setLoadingState(false);
    }
  }

  // Validation methods
  String? validateSupplierName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Supplier name is required';
    }
    if (value.length < 2) {
      return 'Supplier name must be at least 2 characters';
    }
    return null;
  }

  String? validateAddress(String? value) {
    if (value == null || value.isEmpty) {
      return 'Address is required';
    }
    return null;
  }

  String? validatePhoneNo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (value.length < 10) {
      return 'Phone number must be at least 10 digits';
    }
    return null;
  }

  String? validatePinCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'Pin code is required';
    }
    if (value.length < 6) {
      return 'Pin code must be at least 6 digits';
    }
    return null;
  }

  String? validateCity(String? value) {
    if (value == null || value.isEmpty) {
      return 'City is required';
    }
    return null;
  }

  String? validateOpenBalance(String? value) {
    if (value == null || value.isEmpty) {
      return 'Open balance is required';
    }
    if (double.tryParse(value) == null) {
      return 'Please enter a valid amount';
    }
    return null;
  }

  String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Date is required';
    }
    return null;
  }

  String? validateGstIN(String? value) {
    if (value == null || value.isEmpty) {
      return 'GSTIN is required';
    }
    return null;
  }

  String? validateAccountNo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Account number is required';
    }
    return null;
  }

  String? validateIfscCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'IFSC code is required';
    }
    return null;
  }

  String? validateBankName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Bank name is required';
    }
    return null;
  }

  // Save new supplier data
  Future<void> saveSupplierData() async {
    if (!formKey.currentState!.validate()) {
      print('Form validation failed');
      return;
    }

    // Check if dropdowns are selected
    if (selectedState.value.isEmpty) {
      showErrorMessage(message: 'Please select a state');
      return;
    }

    if (selectedPaymentMethod.value.isEmpty) {
      showErrorMessage(message: 'Please select a payment method');
      return;
    }

    if (selectedSupplierType.value.isEmpty) {
      showErrorMessage(message: 'Please select a supplier type');
      return;
    }

    try {
      setLoadingState(true);
      
      final supplierData = SupplierData(
        supplierId: isEditMode.value ? selectedSupplier.value?.supplierId : 0,
        supplierName: supplierNameController.text.trim(),
        supplieEmail: null,
        address: addressController.text.trim(),
        phoneNo: phoneNoController.text.trim(),
        pinCode: pinCodeController.text.trim(),
        state: selectedState.value,
        city: cityController.text.trim(),
        openBalance: (double.tryParse(openBalanceController.text.trim()) ?? 0.0).toInt().toDouble(),
        date: dateController.text.trim(),
        gstIN: gstINController.text.trim(),
        paymentMethod: selectedPaymentMethod.value,
        accountNo: accountNoController.text.trim(),
        ifscCode: ifscCodeController.text.trim(),
        bankName: bankNameController.text.trim(),
        supplierType: selectedSupplierType.value,
      );

      print('Supplier data created: ${supplierData.toJson()}');
      bool success;
      if (isEditMode.value) {
        success = await _service.updateSupplierData(supplierData);
      } else {
        success = await _service.saveSupplierData(supplierData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Supplier data updated successfully' 
            : 'Supplier data saved successfully'
        );
        _clearForm();
        // Refresh the list
        await fetchSupplierData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update supplier data' 
            : 'Failed to save supplier data'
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
    supplierNameController.clear();
    addressController.clear();
    phoneNoController.clear();
    pinCodeController.clear();
    cityController.clear();
    openBalanceController.text = '0';
    dateController.text = _getCurrentDate();
    gstINController.clear();
    accountNoController.clear();
    ifscCodeController.clear();
    bankNameController.clear();
    selectedState.value = '';
    selectedPaymentMethod.value = '';
    selectedSupplierType.value = '';
    isEditMode.value = false;
    selectedSupplier.value = null;
  }

  // Edit supplier
  void editSupplier(SupplierData supplier) {
    selectedSupplier.value = supplier;
    isEditMode.value = true;
    
    // Populate form with supplier data
    supplierNameController.text = supplier.supplierName ?? '';
    addressController.text = supplier.address ?? '';
    phoneNoController.text = supplier.phoneNo ?? '';
    pinCodeController.text = supplier.pinCode ?? '';
    cityController.text = supplier.city ?? '';
    openBalanceController.text = supplier.openBalance?.toString() ?? '0';
    dateController.text = supplier.date ?? _getCurrentDate();
    gstINController.text = supplier.gstIN ?? '';
    accountNoController.text = supplier.accountNo ?? '';
    ifscCodeController.text = supplier.ifscCode ?? '';
    bankNameController.text = supplier.bankName ?? '';
    selectedState.value = supplier.state ?? '';
    selectedPaymentMethod.value = supplier.paymentMethod ?? '';
    selectedSupplierType.value = supplier.supplierType ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Search supplier data
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredSupplierList.value = supplierList;
    } else {
      filteredSupplierList.value = supplierList.where((supplier) {
        return (supplier.supplierName?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (supplier.state?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (supplier.city?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (supplier.supplierType?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false) ||
               (supplier.phoneNo?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? false);
      }).toList();
    }
  }

  // Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredSupplierList.value = supplierList;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchSupplierData();
  }
}
