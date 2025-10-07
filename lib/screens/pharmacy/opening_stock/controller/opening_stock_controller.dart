import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/data_model/opening_stock_model.dart';
import 'package:hms/data_model/company_model.dart';
import 'package:hms/data_model/item_master_model.dart';
import 'package:hms/screens/pharmacy/opening_stock/service/opening_stock_service.dart';

class OpeningStockController extends GetxController {
  final OpeningStockService _openingStockService = Get.find<OpeningStockService>();

  // Controllers
  final dateController = TextEditingController();
  final batchNoController = TextEditingController();
  final expiryDateController = TextEditingController();
  final quantityController = TextEditingController();
  final quantityPcsController = TextEditingController();
  final mrpController = TextEditingController();
  final purchaseRateController = TextEditingController();
  final searchController = TextEditingController();

  // Observable variables
  final RxList<OpeningStockData> openingStockList = <OpeningStockData>[].obs;
  final RxList<OpeningStockData> filteredOpeningStockList = <OpeningStockData>[].obs;
  final RxList<CompanyData> companyList = <CompanyData>[].obs;
  final RxList<ItemMasterData> itemList = <ItemMasterData>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;
  final RxString searchQuery = ''.obs;

  // Dropdown selections
  final RxString selectedCompany = ''.obs;
  final RxString selectedItem = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeData();
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    dateController.dispose();
    batchNoController.dispose();
    expiryDateController.dispose();
    quantityController.dispose();
    quantityPcsController.dispose();
    mrpController.dispose();
    purchaseRateController.dispose();
    searchController.dispose();
    super.onClose();
  }

  /// Initialize all data
  Future<void> _initializeData() async {
    await Future.wait([
      fetchOpeningStockData(),
      fetchCompanies(),
      fetchItems(),
    ]);
  }

  /// Fetch opening stock data from API
  Future<void> fetchOpeningStockData() async {
    try {
      isLoading.value = true;
      final response = await _openingStockService.getOpeningStockData();
      if (response.status == 200 && response.data != null) {
        openingStockList.value = response.data!;
        filteredOpeningStockList.value = openingStockList;
      } else {
        Get.snackbar(
          'Error',
          response.message ?? 'Failed to fetch opening stock data',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to fetch opening stock data: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetch companies for dropdown
  Future<void> fetchCompanies() async {
    try {
      final response = await _openingStockService.getCompanies();
      if (response.status == 200 && response.data != null) {
        companyList.value = response.data!;
      }
    } catch (e) {
      print('Error fetching companies: $e');
    }
  }

  /// Fetch items for dropdown
  Future<void> fetchItems() async {
    try {
      final response = await _openingStockService.getItems();
      if (response.status == 200) {
        itemList.value = response.data;
      }
    } catch (e) {
      print('Error fetching items: $e');
    }
  }

  /// Save opening stock data
  Future<void> saveOpeningStock() async {
    if (!_validateForm()) return;

    try {
      isSaving.value = true;
      final data = {
        'date': dateController.text.trim(),
        'medicineId': _getSelectedItemId(),
        'companyId': _getSelectedCompanyId(),
        'batchNo': batchNoController.text.trim(),
        'expiryDate': expiryDateController.text.trim(),
        'quantityPacket': double.tryParse(quantityController.text.trim()) ?? 0.0,
        'quantityPcs': int.tryParse(quantityPcsController.text.trim()) ?? 0,
        'mrp': double.tryParse(mrpController.text.trim()) ?? 0.0,
        'purchaseRate': double.tryParse(purchaseRateController.text.trim()) ?? 0.0,
      };

      print('Saving opening stock data: $data');
      final response = await _openingStockService.saveOpeningStockData(data);
      print('Save response: ${response.status} - ${response.message}');
      
      if (response.status == 200) {
        Get.snackbar(
          'Success',
          'Opening stock is added successfully',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
        _clearForm();
        fetchOpeningStockData(); // Refresh the list
      } else {
        Get.snackbar(
          'Error',
          response.message ?? 'Failed to save opening stock data',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('Error saving opening stock: $e');
      Get.snackbar(
        'Error',
        'Failed to save opening stock data: $e',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isSaving.value = false;
    }
  }

  /// Get selected company ID
  int? _getSelectedCompanyId() {
    final company = companyList.firstWhereOrNull(
      (c) => c.companyName == selectedCompany.value,
    );
    return company?.companyId;
  }

  /// Get selected item ID
  int? _getSelectedItemId() {
    final item = itemList.firstWhereOrNull(
      (i) => i.medicineName == selectedItem.value,
    );
    return item?.medicineId;
  }

  /// Validate form
  bool _validateForm() {
    if (dateController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select date',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return false;
    }
    if (selectedCompany.value.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select company',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return false;
    }
    if (selectedItem.value.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select item',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return false;
    }
    if (batchNoController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please enter batch number',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return false;
    }
    if (expiryDateController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please select expiry date',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  /// Clear form
  void _clearForm() {
    dateController.clear();
    selectedCompany.value = '';
    selectedItem.value = '';
    batchNoController.clear();
    expiryDateController.clear();
    quantityController.clear();
    quantityPcsController.clear();
    mrpController.clear();
    purchaseRateController.clear();
  }

  /// Search functionality
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredOpeningStockList.value = openingStockList;
    } else {
      filteredOpeningStockList.value = openingStockList
          .where((stock) =>
              (stock.companyName ?? '')
                  .toLowerCase()
                  .contains(searchQuery.value.toLowerCase()) ||
              (stock.medicineName ?? '')
                  .toLowerCase()
                  .contains(searchQuery.value.toLowerCase()) ||
              (stock.batchNo ?? '')
                  .toLowerCase()
                  .contains(searchQuery.value.toLowerCase()))
          .toList();
    }
  }

  /// Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredOpeningStockList.value = openingStockList;
  }

  /// Refresh data
  Future<void> refreshData() async {
    await _initializeData();
  }

  /// Select date
  Future<void> selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      controller.text = '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
    }
  }
}
