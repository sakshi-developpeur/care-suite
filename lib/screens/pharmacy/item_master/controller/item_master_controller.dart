import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/item_master_model.dart';
import 'package:hms/data_model/medicine_category_model.dart';
import 'package:hms/data_model/company_model.dart';
import 'package:hms/data_model/hsn_model.dart';
import 'package:hms/data_model/tax_model.dart';
import '../service/item_master_service.dart';

class ItemMasterController extends BaseController {
  final ItemMasterService _service = ItemMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController itemNameController = TextEditingController();
  final TextEditingController rackNoController = TextEditingController();
  final TextEditingController conversionController = TextEditingController();
  final TextEditingController mrpController = TextEditingController();
  final TextEditingController purchaseRateController = TextEditingController();
  final TextEditingController costPerPcsController = TextEditingController();
  final TextEditingController reOrderQtyController = TextEditingController();
  final TextEditingController maxQtyController = TextEditingController();
  final TextEditingController itemDisc1Controller = TextEditingController();
  final TextEditingController itemDisc2Controller = TextEditingController();
  final TextEditingController maxDiscController = TextEditingController();
  final TextEditingController minMarginController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Dropdown values
  final RxString selectedItemStatus = 'Continue'.obs;
  final RxString selectedCategory = ''.obs;
  final RxString selectedCompany = ''.obs;
  final RxString selectedHsn = ''.obs;
  final RxString selectedTax = ''.obs;
  final RxString selectedDiscountApplicable = 'No'.obs;

  // Data lists
  final RxList<ItemMasterData> itemMasterList = <ItemMasterData>[].obs;
  final RxList<ItemMasterData> filteredItemMasterList = <ItemMasterData>[].obs;
  final RxList<MedicineCategoryData> categoryList = <MedicineCategoryData>[].obs;
  final RxList<CompanyData> companyList = <CompanyData>[].obs;
  final RxList<HsnData> hsnList = <HsnData>[].obs;
  final RxList<TaxData> taxList = <TaxData>[].obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<ItemMasterData?> selectedItem = Rx<ItemMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchItemMasterData();
    fetchMedicineCategories();
    fetchCompanies();
    fetchHsnData();
    fetchTaxData();
    searchController.addListener(_onSearchChanged);
    _setDefaultValues();
  }

  @override
  void onClose() {
    itemNameController.dispose();
    rackNoController.dispose();
    conversionController.dispose();
    mrpController.dispose();
    purchaseRateController.dispose();
    costPerPcsController.dispose();
    reOrderQtyController.dispose();
    maxQtyController.dispose();
    itemDisc1Controller.dispose();
    itemDisc2Controller.dispose();
    maxDiscController.dispose();
    minMarginController.dispose();
    searchController.dispose();
    super.onClose();
  }

  void _setDefaultValues() {
    selectedItemStatus.value = 'Continue';
    selectedDiscountApplicable.value = 'No';
    mrpController.text = '0';
    purchaseRateController.text = '0';
    costPerPcsController.text = '0';
    reOrderQtyController.text = '0';
    maxQtyController.text = '0';
    itemDisc1Controller.text = '0';
    itemDisc2Controller.text = '0';
    maxDiscController.text = '0';
    minMarginController.text = '0';
  }

  // Fetch item master data
  Future<void> fetchItemMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getItemMasterData();
      if (response != null) {
        itemMasterList.value = response.data;
        filteredItemMasterList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching item master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Fetch medicine categories
  Future<void> fetchMedicineCategories() async {
    try {
      final response = await _service.getMedicineCategories();
      if (response != null) {
        categoryList.value = response.data ?? [];
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching medicine categories: $e');
    }
  }

  // Fetch companies
  Future<void> fetchCompanies() async {
    try {
      final response = await _service.getCompanies();
      if (response != null) {
        companyList.value = response.data ?? [];
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching companies: $e');
    }
  }

  // Fetch HSN data
  Future<void> fetchHsnData() async {
    try {
      final response = await _service.getHsnData();
      if (response != null) {
        hsnList.value = response.data ?? [];
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching HSN data: $e');
    }
  }

  // Fetch tax data
  Future<void> fetchTaxData() async {
    try {
      final response = await _service.getTaxData();
      if (response != null) {
        taxList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching tax data: $e');
    }
  }

  // Validation methods
  String? validateItemName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter item name';
    }
    return null;
  }

  String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    return null;
  }

  String? validateNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    if (double.tryParse(value) == null) {
      return 'Please enter a valid number for $fieldName';
    }
    return null;
  }

  String? validateInteger(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    if (int.tryParse(value) == null) {
      return 'Please enter a valid number for $fieldName';
    }
    return null;
  }

  // Get current date
  String _getCurrentDate() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  // Save Item Master
  Future<void> saveItemMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }
    if (selectedCategory.value.isEmpty) {
      showErrorMessage(message: 'Please select a category.');
      return;
    }
    if (selectedCompany.value.isEmpty) {
      showErrorMessage(message: 'Please select a company.');
      return;
    }
    if (selectedHsn.value.isEmpty) {
      showErrorMessage(message: 'Please select HSN/SAC.');
      return;
    }
    if (selectedTax.value.isEmpty) {
      showErrorMessage(message: 'Please select tax slab.');
      return;
    }

    try {
      setLoadingState(true);

      final itemMasterData = ItemMasterData(
        medicineId: isEditMode.value ? selectedItem.value?.medicineId : 0,
        categoryName: getSelectedCategoryName(),
        companyName: getSelectedCompanyName(),
        medicineName: itemNameController.text.trim(),
        companyId: getSelectedCompanyId(),
        medicineCategoryId: getSelectedCategoryId(),
        purcaseDate: _getCurrentDate(),
        itmeStatus: selectedItemStatus.value == 'Continue',
        rackNoString: rackNoController.text.trim(),
        hsnIdLong: getSelectedHsnId(),
        hsnCodeString: getSelectedHsnCode(),
        taxId: getSelectedTaxId(),
        conversion: conversionController.text.trim(),
        mrp: double.tryParse(mrpController.text) ?? 0.0,
        purchaseRate: double.tryParse(purchaseRateController.text) ?? 0.0,
        costPerPcs: int.tryParse(costPerPcsController.text) ?? 0,
        reOrderQty: int.tryParse(reOrderQtyController.text) ?? 0,
        maxQty: int.tryParse(maxQtyController.text) ?? 0,
        discountApplicable: selectedDiscountApplicable.value,
        itemDisc1: double.tryParse(itemDisc1Controller.text) ?? 0.0,
        itemDisc2: double.tryParse(itemDisc2Controller.text) ?? 0.0,
        maxDisc: double.tryParse(maxDiscController.text) ?? 0.0,
        minMargin: double.tryParse(minMarginController.text) ?? 0.0,
      );

      print('Item master data created: ${itemMasterData.toJson()}');
      bool success;
      if (isEditMode.value) {
        success = await _service.updateItemMasterData(itemMasterData);
      } else {
        success = await _service.saveItemMasterData(itemMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Item Master updated successfully' 
            : 'Item Master saved successfully'
        );
        _clearForm();
        await fetchItemMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Item Master' 
            : 'Failed to save Item Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  void _clearForm() {
    itemNameController.clear();
    rackNoController.clear();
    conversionController.clear();
    mrpController.text = '0';
    purchaseRateController.text = '0';
    costPerPcsController.text = '0';
    reOrderQtyController.text = '0';
    maxQtyController.text = '0';
    itemDisc1Controller.text = '0';
    itemDisc2Controller.text = '0';
    maxDiscController.text = '0';
    minMarginController.text = '0';
    selectedItemStatus.value = 'Continue';
    selectedCategory.value = '';
    selectedCompany.value = '';
    selectedHsn.value = '';
    selectedTax.value = '';
    selectedDiscountApplicable.value = 'No';
    isEditMode.value = false;
    selectedItem.value = null;
  }

  // Edit item
  void editItem(ItemMasterData item) {
    selectedItem.value = item;
    isEditMode.value = true;
    
    // Populate form with item data
    itemNameController.text = item.medicineName ?? '';
    rackNoController.text = item.rackNoString ?? '';
    conversionController.text = item.conversion ?? '';
    mrpController.text = item.mrp?.toString() ?? '0';
    purchaseRateController.text = item.purchaseRate?.toString() ?? '0';
    costPerPcsController.text = item.costPerPcs?.toString() ?? '0';
    reOrderQtyController.text = item.reOrderQty?.toString() ?? '0';
    maxQtyController.text = item.maxQty?.toString() ?? '0';
    itemDisc1Controller.text = item.itemDisc1?.toString() ?? '0';
    itemDisc2Controller.text = item.itemDisc2?.toString() ?? '0';
    maxDiscController.text = item.maxDisc?.toString() ?? '0';
    minMarginController.text = item.minMargin?.toString() ?? '0';
    selectedItemStatus.value = item.itmeStatus == true ? 'Continue' : 'Discontinue';
    selectedDiscountApplicable.value = item.discountApplicable ?? 'No';
    
    // Set dropdown values with a small delay to ensure lists are populated
    Future.delayed(const Duration(milliseconds: 100), () {
      _setDropdownValues(item);
    });
  }

  // Helper method to set dropdown values safely
  void _setDropdownValues(ItemMasterData item) {
    // Set category - find by name and set in correct format
    if (categoryList.isNotEmpty) {
      try {
        final categoryMatch = categoryList.firstWhere(
          (cat) => cat.categoryName == item.categoryName
        );
        selectedCategory.value = '${categoryMatch.medicineCategoryId} - ${categoryMatch.categoryName}';
      } catch (e) {
        selectedCategory.value = '${categoryList.first.medicineCategoryId} - ${categoryList.first.categoryName}';
      }
    }
    
    // Set company - find by name and set in correct format
    if (companyList.isNotEmpty) {
      try {
        final companyMatch = companyList.firstWhere(
          (comp) => comp.companyName == item.companyName
        );
        selectedCompany.value = '${companyMatch.companyId} - ${companyMatch.companyName}';
      } catch (e) {
        selectedCompany.value = '${companyList.first.companyId} - ${companyList.first.companyName}';
      }
    }
    
    // Set HSN - find by code and set in correct format
    if (hsnList.isNotEmpty) {
      try {
        final hsnMatch = hsnList.firstWhere(
          (hsn) => hsn.hsnCodeString == item.hsnCodeString
        );
        selectedHsn.value = '${hsnMatch.hsnIdLong} - ${hsnMatch.hsnCodeString}';
      } catch (e) {
        selectedHsn.value = '${hsnList.first.hsnIdLong} - ${hsnList.first.hsnCodeString}';
      }
    }
    
    // Set tax - find by ID and set in correct format
    if (taxList.isNotEmpty) {
      try {
        final taxMatch = taxList.firstWhere(
          (tax) => tax.taxId == item.taxId
        );
        selectedTax.value = '${taxMatch.taxId} - ${taxMatch.tax}';
      } catch (e) {
        selectedTax.value = '${taxList.first.taxId} - ${taxList.first.tax}';
      }
    }
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Search functionality
  void _onSearchChanged() {
    _applySearch(searchController.text);
  }

  void _applySearch(String query) {
    if (query.isEmpty) {
      filteredItemMasterList.value = itemMasterList;
    } else {
      filteredItemMasterList.value = itemMasterList.where((item) {
        final searchLower = query.toLowerCase();
        return (item.medicineName?.toLowerCase().contains(searchLower) ?? false) ||
            (item.categoryName?.toLowerCase().contains(searchLower) ?? false) ||
            (item.companyName?.toLowerCase().contains(searchLower) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    _applySearch('');
  }

  Future<void> refreshData() async {
    await fetchItemMasterData();
    await fetchMedicineCategories();
    await fetchCompanies();
    await fetchHsnData();
    await fetchTaxData();
  }

  // Get category options for dropdown
  List<String> getCategoryOptions() {
    final options = categoryList.map((category) => '${category.medicineCategoryId} - ${category.categoryName}').toList();
    // Remove duplicates while preserving order
    return options.toSet().toList();
  }

  // Get category name from selected option
  String getSelectedCategoryName() {
    if (selectedCategory.value.isEmpty) return '';
    final parts = selectedCategory.value.split(' - ');
    return parts.length > 1 ? parts[1] : selectedCategory.value;
  }

  // Get category ID from selected option
  int getSelectedCategoryId() {
    if (selectedCategory.value.isEmpty) return 0;
    final parts = selectedCategory.value.split(' - ');
    return int.tryParse(parts[0]) ?? 0;
  }

  // Get company options for dropdown
  List<String> getCompanyOptions() {
    final options = companyList.map((company) => '${company.companyId} - ${company.companyName}').toList();
    // Remove duplicates while preserving order
    return options.toSet().toList();
  }

  // Get company name from selected option
  String getSelectedCompanyName() {
    if (selectedCompany.value.isEmpty) return '';
    final parts = selectedCompany.value.split(' - ');
    return parts.length > 1 ? parts[1] : selectedCompany.value;
  }

  // Get company ID from selected option
  int getSelectedCompanyId() {
    if (selectedCompany.value.isEmpty) return 0;
    final parts = selectedCompany.value.split(' - ');
    return int.tryParse(parts[0]) ?? 0;
  }

  // Get HSN options for dropdown
  List<String> getHsnOptions() {
    final options = hsnList.map((hsn) => '${hsn.hsnIdLong} - ${hsn.hsnCodeString}').toList();
    // Remove duplicates while preserving order
    return options.toSet().toList();
  }

  // Get HSN ID from selected option
  int getSelectedHsnId() {
    if (selectedHsn.value.isEmpty) return 0;
    final parts = selectedHsn.value.split(' - ');
    return int.tryParse(parts[0]) ?? 0;
  }

  // Get HSN code from selected option
  String getSelectedHsnCode() {
    if (selectedHsn.value.isEmpty) return '';
    final parts = selectedHsn.value.split(' - ');
    return parts.length > 1 ? parts[1] : selectedHsn.value;
  }

  // Get tax options for dropdown
  List<String> getTaxOptions() {
    final options = taxList.map((tax) => '${tax.taxId} - ${tax.tax}').toList();
    // Remove duplicates while preserving order
    return options.toSet().toList();
  }

  // Get tax ID from selected option
  int getSelectedTaxId() {
    if (selectedTax.value.isEmpty) return 0;
    final parts = selectedTax.value.split(' - ');
    return int.tryParse(parts[0]) ?? 0;
  }
}
