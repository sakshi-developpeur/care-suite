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
        medicineId: 0, // New item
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
      final success = await _service.saveItemMasterData(itemMasterData);

      if (success) {
        showSuccessMessage(message: 'Item Master saved successfully');
        _clearForm();
        await fetchItemMasterData();
      } else {
        showErrorMessage(message: 'Failed to save Item Master');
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
    return categoryList.map((category) => '${category.medicineCategoryId} - ${category.categoryName}').toList();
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
    return companyList.map((company) => '${company.companyId} - ${company.companyName}').toList();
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
    return hsnList.map((hsn) => '${hsn.hsnIdLong} - ${hsn.hsnCodeString}').toList();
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
    return taxList.map((tax) => '${tax.taxId} - ${tax.tax}').toList();
  }

  // Get tax ID from selected option
  int getSelectedTaxId() {
    if (selectedTax.value.isEmpty) return 0;
    final parts = selectedTax.value.split(' - ');
    return int.tryParse(parts[0]) ?? 0;
  }
}
