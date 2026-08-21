import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/service_type_master_model.dart';
import '../service/service_type_master_service.dart';

class ServiceTypeMasterController extends BaseController {
  final ServiceTypeMasterService _service = ServiceTypeMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController serviceTypeNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Data lists
  final RxList<ServiceTypeMasterData> serviceTypeMasterList = <ServiceTypeMasterData>[].obs;
  final RxList<ServiceTypeMasterData> filteredServiceTypeMasterList = <ServiceTypeMasterData>[].obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<ServiceTypeMasterData?> selectedServiceType = Rx<ServiceTypeMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchServiceTypeMasterData();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    serviceTypeNameController.dispose();
    descriptionController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch service type master data
  Future<void> fetchServiceTypeMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getServiceTypeMasterData();
      if (response != null) {
        serviceTypeMasterList.value = response.data;
        filteredServiceTypeMasterList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching service type master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Search functionality
  void _onSearchChanged() {
    _applySearch();
  }

  void _applySearch() {
    final query = searchController.text.toLowerCase();
    if (query.isEmpty) {
      filteredServiceTypeMasterList.value = serviceTypeMasterList;
    } else {
      filteredServiceTypeMasterList.value = serviceTypeMasterList.where((serviceType) {
        return (serviceType.serviceTypeName?.toLowerCase().contains(query) ?? false) ||
               (serviceType.description?.toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    _applySearch();
  }

  Future<void> refreshData() async {
    await fetchServiceTypeMasterData();
  }

  // Validation methods
  String? validateServiceTypeName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter service type name';
    }
    return null;
  }

  String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter description';
    }
    return null;
  }

  // Save Service Type Master
  Future<void> saveServiceTypeMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      final serviceTypeMasterData = ServiceTypeMasterData(
        id: isEditMode.value ? selectedServiceType.value?.id : 0,
        serviceTypeName: serviceTypeNameController.text.trim(),
        description: descriptionController.text.trim(),
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateServiceTypeMaster(serviceTypeMasterData);
      } else {
        success = await _service.saveServiceTypeMaster(serviceTypeMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Service Type Master updated successfully' 
            : 'Service Type Master saved successfully'
        );
        _clearForm();
        await fetchServiceTypeMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Service Type Master' 
            : 'Failed to save Service Type Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit service type
  void editServiceType(ServiceTypeMasterData serviceType) {
    selectedServiceType.value = serviceType;
    isEditMode.value = true;
    
    // Populate form with service type data
    serviceTypeNameController.text = serviceType.serviceTypeName ?? '';
    descriptionController.text = serviceType.description ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    serviceTypeNameController.clear();
    descriptionController.clear();
    isEditMode.value = false;
    selectedServiceType.value = null;
  }
}

