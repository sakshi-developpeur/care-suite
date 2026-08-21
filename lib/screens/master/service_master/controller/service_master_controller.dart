import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/service_master_model.dart';
import 'package:hms/data_model/service_type_master_model.dart';
import '../service/service_master_service.dart';
import '../../service_type_master/service/service_type_master_service.dart';

class ServiceMasterController extends BaseController {
  final ServiceMasterService _service = ServiceMasterService();
  final ServiceTypeMasterService _serviceTypeService = ServiceTypeMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController serviceNameController = TextEditingController();
  final TextEditingController serviceRateController = TextEditingController();
  final TextEditingController remarkController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Dropdown values
  final RxString selectedServiceType = ''.obs;

  // Data lists
  final RxList<ServiceMasterData> serviceMasterList = <ServiceMasterData>[].obs;
  final RxList<ServiceMasterData> filteredServiceMasterList = <ServiceMasterData>[].obs;
  final RxList<ServiceTypeMasterData> serviceTypeList = <ServiceTypeMasterData>[].obs;

  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<ServiceMasterData?> selectedService = Rx<ServiceMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchServiceMasterData();
    fetchServiceTypeData();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    serviceNameController.dispose();
    serviceRateController.dispose();
    remarkController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch service master data
  Future<void> fetchServiceMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getServiceMasterData();
      if (response != null) {
        serviceMasterList.value = response.data;
        filteredServiceMasterList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching service master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Fetch service type data for dropdown
  Future<void> fetchServiceTypeData() async {
    try {
      final response = await _serviceTypeService.getServiceTypeMasterData();
      if (response != null) {
        serviceTypeList.value = response.data;
      }
    } catch (e) {
      print('Error fetching service type data: $e');
    }
  }

  // Search functionality
  void _onSearchChanged() {
    _applySearch();
  }

  void _applySearch() {
    final query = searchController.text.toLowerCase();
    if (query.isEmpty) {
      filteredServiceMasterList.value = serviceMasterList;
    } else {
      filteredServiceMasterList.value = serviceMasterList.where((service) {
        return (service.serviceName?.toLowerCase().contains(query) ?? false) ||
               (service.serviceTypeName?.toLowerCase().contains(query) ?? false) ||
               (service.remark?.toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    _applySearch();
  }

  Future<void> refreshData() async {
    await fetchServiceMasterData();
    await fetchServiceTypeData();
  }

  // Validation methods
  String? validateServiceName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter service name';
    }
    return null;
  }

  String? validateServiceRate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter service rate';
    }
    if (double.tryParse(value) == null) {
      return 'Please enter a valid number';
    }
    if (double.parse(value) < 0) {
      return 'Service rate cannot be negative';
    }
    return null;
  }

  String? validateServiceType(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select service type';
    }
    return null;
  }

  // Save Service Master
  Future<void> saveServiceMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      // Find the service type ID from the selected service type name
      int serviceTypeId = 0;
      try {
        final selectedServiceTypeData = serviceTypeList.firstWhere(
          (serviceType) => serviceType.serviceTypeName == selectedServiceType.value
        );
        serviceTypeId = selectedServiceTypeData.id ?? 0;
      } catch (e) {
        print('Service type not found: ${selectedServiceType.value}');
        serviceTypeId = 0;
      }

      final serviceMasterData = ServiceMasterData(
        serId: isEditMode.value ? selectedService.value?.serId : 0,
        serviceTypeName: selectedServiceType.value,
        serviceName: serviceNameController.text.trim(),
        serviceRate: double.tryParse(serviceRateController.text.trim()) ?? 0.0,
        remark: remarkController.text.trim(),
        id: serviceTypeId, // Use the actual service type ID
      );

      bool success = await _service.saveServiceMaster(serviceMasterData);

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Service Master updated successfully' 
            : 'Service Master saved successfully'
        );
        _clearForm();
        await fetchServiceMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Service Master' 
            : 'Failed to save Service Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit service
  void editService(ServiceMasterData service) {
    selectedService.value = service;
    isEditMode.value = true;
    
    // Populate form with service data
    selectedServiceType.value = service.serviceTypeName ?? '';
    serviceNameController.text = service.serviceName ?? '';
    serviceRateController.text = service.serviceRate?.toString() ?? '';
    remarkController.text = service.remark ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    selectedServiceType.value = '';
    serviceNameController.clear();
    serviceRateController.clear();
    remarkController.clear();
    isEditMode.value = false;
    selectedService.value = null;
  }
}
