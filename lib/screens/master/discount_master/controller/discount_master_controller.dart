import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/discount_master_model.dart';
import '../service/discount_master_service.dart';

class DiscountMasterController extends BaseController {
  final DiscountMasterService _service = DiscountMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController discountPercentageController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Data lists
  final RxList<DiscountMasterData> discountMasterList = <DiscountMasterData>[].obs;
  final RxList<DiscountMasterData> filteredDiscountMasterList = <DiscountMasterData>[].obs;
  final RxList<UserData> userList = <UserData>[].obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<DiscountMasterData?> selectedDiscount = Rx<DiscountMasterData?>(null);
  final RxInt selectedUserId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchDiscountMasterData();
    fetchUsers();
  }

  @override
  void onClose() {
    discountPercentageController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch discount master data
  Future<void> fetchDiscountMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getDiscountMasterData();
      
      if (response != null && response.data != null) {
        discountMasterList.value = response.data!;
        filteredDiscountMasterList.value = response.data!;
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to fetch discount master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Fetch users for dropdown
  Future<void> fetchUsers() async {
    try {
      final response = await _service.getAllUsers();
      
      if (response != null && response.data != null) {
        userList.value = response.data!;
      }
    } catch (e) {
      print('Error fetching users: $e');
    }
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchDiscountMasterData();
    await fetchUsers();
  }

  // Search functionality
  void searchDiscountMaster(String query) {
    if (query.isEmpty) {
      filteredDiscountMasterList.value = discountMasterList;
    } else {
      filteredDiscountMasterList.value = discountMasterList
          .where((discount) =>
              discount.discountPercentage.toString().contains(query) ||
              discount.roles?.toLowerCase().contains(query.toLowerCase()) == true)
          .toList();
    }
  }

  // Validation methods
  String? validateDiscountPercentage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter discount percentage';
    }
    
    final percentage = double.tryParse(value);
    if (percentage == null) {
      return 'Please enter a valid number';
    }
    
    if (percentage < 0 || percentage > 100) {
      return 'Percentage must be between 0 and 100';
    }
    
    return null;
  }

  String? validateUser(String? value) {
    if (selectedUserId.value == 0) {
      return 'Please select a user';
    }
    return null;
  }

  // Save Discount Master
  Future<void> saveDiscountMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      final discountMasterData = DiscountMasterData(
        discountId: isEditMode.value ? selectedDiscount.value?.discountId : null,
        discountPercentage: double.tryParse(discountPercentageController.text.trim()),
        userId: selectedUserId.value,
        roles: null, // Will be set by the server
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateDiscountMaster(discountMasterData);
      } else {
        success = await _service.saveDiscountMaster(discountMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Discount Master updated successfully' 
            : 'Discount Master saved successfully'
        );
        _clearForm();
        await fetchDiscountMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Discount Master' 
            : 'Failed to save Discount Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit discount master
  void editDiscountMaster(DiscountMasterData discount) {
    selectedDiscount.value = discount;
    isEditMode.value = true;
    
    // Populate form with discount data
    discountPercentageController.text = discount.discountPercentage?.toString() ?? '';
    selectedUserId.value = discount.userId ?? 0;
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    discountPercentageController.clear();
    selectedUserId.value = 0;
    isEditMode.value = false;
    selectedDiscount.value = null;
  }

  // Get user name by ID
  String getUserNameById(int userId) {
    final user = userList.firstWhereOrNull((user) => user.userId == userId);
    return user?.name ?? 'Unknown User';
  }
}
