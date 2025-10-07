import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/medicine_category_model.dart';
import '../service/category_master_service.dart';

class CategoryMasterController extends BaseController {
  final CategoryMasterService _service = CategoryMasterService();

  // Form controllers
  final categoryNameController = TextEditingController();
  final searchController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // Observable variables
  final RxList<MedicineCategoryData> categoryList = <MedicineCategoryData>[].obs;
  final RxList<MedicineCategoryData> filteredCategoryList = <MedicineCategoryData>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    categoryNameController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch categories from API
  Future<void> fetchCategories() async {
    try {
      setLoadingState(true);
      final response = await _service.getMedicineCategories();

      if (response != null && response.data != null) {
        categoryList.value = response.data!;
        filteredCategoryList.value = response.data!;
      } else {
        categoryList.value = [];
        filteredCategoryList.value = [];
      }
    } catch (e) {
      categoryList.value = [];
      filteredCategoryList.value = [];
      showErrorMessage(message: 'Failed to fetch categories');
    } finally {
      setLoadingState(false);
    }
  }

  // Validate category name
  String? validateCategoryName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Category name is required';
    }
    if (value.length < 2) {
      return 'Category name must be at least 2 characters';
    }
    return null;
  }

  // Save new category
  Future<void> saveCategory() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      setLoadingState(true);
      
      final categoryData = MedicineCategoryData(
        medicineCategoryId: 0, // New category
        categoryName: categoryNameController.text.trim(),
      );

      final success = await _service.saveMedicineCategory(categoryData);

      if (success) {
        showSuccessMessage(message: 'Category saved successfully');
        categoryNameController.clear();
        // Refresh the list
        await fetchCategories();
      } else {
        showErrorMessage(message: 'Failed to save category');
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred while saving');
    } finally {
      setLoadingState(false);
    }
  }

  // Search categories
  void _onSearchChanged() {
    searchQuery.value = searchController.text;
    _applySearch();
  }

  void _applySearch() {
    if (searchQuery.value.isEmpty) {
      filteredCategoryList.value = categoryList;
    } else {
      filteredCategoryList.value = categoryList.where((category) {
        return category.categoryName!
            .toLowerCase()
            .contains(searchQuery.value.toLowerCase());
      }).toList();
    }
  }

  // Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredCategoryList.value = categoryList;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchCategories();
  }
}
