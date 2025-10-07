import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/ipd_model.dart';
import 'package:hms/screens/receptionist_role/ipd_registration/service/ipd_service.dart';
import 'package:hms/app_manager/utils/app_color.dart';

class IpdController extends BaseController {
  final IpdService _service = IpdService();

  // Observable variables
  final RxList<IpdData> ipdList = <IpdData>[].obs;
  final RxList<IpdData> filteredIpdList = <IpdData>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedFilter = 'All'.obs;

  // Filter options
  final RxList<String> filterOptions = <String>[
    'All',
    'Male',
    'Female',
    'Normal',
    'Emergency',
    'Today',
  ].obs;

  @override
  void onInit() {
    super.onInit();
    fetchIpdData();
  }

  // Fetch IPD data from API
  Future<void> fetchIpdData() async {
    try {
      setLoadingState(true);
      final response = await _service.getIpdData();

      if (response != null) {
        ipdList.value = response.content ?? [];
        filteredIpdList.value = response.content ?? [];
      }
    } catch (e) {
      ipdList.value = [];
      filteredIpdList.value = [];
      print('Error: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Search IPD records
  void searchIpd(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  // Apply filter
  void applyFilter(String filter) {
    selectedFilter.value = filter;
    _applyFilters();
  }

  // Apply filters and search
  void _applyFilters() {
    List<IpdData> filtered = ipdList;

    // Apply text search
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered.where((ipd) {
        return ipd.patientName!.toLowerCase().contains(
              searchQuery.value.toLowerCase(),
            ) ||
            ipd.ipdNo!.toLowerCase().contains(
              searchQuery.value.toLowerCase(),
            ) ||
            ipd.mobileNo!.contains(searchQuery.value) ||
            ipd.drName!.toLowerCase().contains(searchQuery.value.toLowerCase());
      }).toList();
    }

    // Apply category filter
    if (selectedFilter.value != 'All') {
      filtered = filtered.where((ipd) {
        switch (selectedFilter.value) {
          case 'Male':
            return ipd.gender!.toLowerCase() == 'male';
          case 'Female':
            return ipd.gender!.toLowerCase() == 'female';
          case 'Normal':
            return ipd.patientType!.toLowerCase() == 'normal';
          case 'Emergency':
            return ipd.patientType!.toLowerCase() == 'emergency';
          case 'Today':
            // For simplicity, we'll skip this filter for now
            return true;
          default:
            return true;
        }
      }).toList();
    }

    filteredIpdList.value = filtered;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchIpdData();
  }

  // Get IPD by ID
  IpdData? getIpdById(int ipdId) {
    try {
      return ipdList.firstWhere((ipd) => ipd.ipdId == ipdId);
    } catch (e) {
      return null;
    }
  }

  // Get patient type color
  Color getPatientTypeColor(String? patientType) {
    switch (patientType?.toLowerCase()) {
      case 'emergency':
        return AppColor.errorColor;
      case 'normal':
        return AppColor.successColor;
      default:
        return AppColor.primaryColor;
    }
  }

  // Get gender icon
  IconData getGenderIcon(String? gender) {
    switch (gender?.toLowerCase()) {
      case 'male':
        return Icons.male;
      case 'female':
        return Icons.female;
      default:
        return Icons.person;
    }
  }
}
