import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/patient_model.dart';
import 'package:hms/screens/receptionist_role/petient_registration/service/get_petient_service.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:flutter/material.dart';

import '../widgets/petient_details_bottom_sheet.dart';

class GetPatientController extends BaseController {
  final GetPetientService _service = GetPetientService();

  // Observable variables
  final RxList<PatientData> patientList = <PatientData>[].obs;
  final RxList<PatientData> filteredPatientList = <PatientData>[].obs;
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
    fetchPatients();
  }

  // Fetch patients from API
  Future<void> fetchPatients() async {
    try {
      setLoadingState(true);
      final response = await _service.getPetientData();

      if (response != null) {
        patientList.value = response.patientData ?? [];
        filteredPatientList.value = response.patientData ?? [];
      } else {
        patientList.value = [];
        showErrorMessage(message: 'Failed to load patients');
      }
    } catch (e) {
      patientList.value = [];
      showErrorMessage(message: 'An error occurred');
    } finally {
      setLoadingState(false);
    }
  }

  // Search patients
  void searchPatients(String query) {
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
    List<PatientData> filtered = patientList;

    // Apply text search
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered.where((patient) {
        final query = searchQuery.value.toLowerCase();

        return (patient.patientName?.toLowerCase().contains(query) ?? false) ||
            (patient.opdNo?.toLowerCase().contains(query) ?? false) ||
            (patient.mobileNo?.contains(searchQuery.value) ?? false) ||
            (patient.drName?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    // Apply category filter
    if (selectedFilter.value != 'All') {
      filtered = filtered.where((patient) {
        switch (selectedFilter.value) {
          case 'Male':
            return patient.gender!.toLowerCase() == 'male';
          case 'Female':
            return patient.gender!.toLowerCase() == 'female';
          case 'Normal':
            return patient.patientType!.toLowerCase() == 'normal';
          case 'Emergency':
            return patient.patientType!.toLowerCase() == 'emergency';
          case 'Today':
            final today = DateTime.now();
            final entryDate = DateTime.parse(patient.entryDate ?? '');
            return entryDate.year == today.year &&
                entryDate.month == today.month &&
                entryDate.day == today.day;
          default:
            return true;
        }
      }).toList();
    }

    filteredPatientList.value = filtered;
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchPatients();
  }

  // Get patient by ID
  PatientData? getPatientById(int patId) {
    try {
      return patientList.firstWhere((patient) => patient.patId == patId);
    } catch (e) {
      return null;
    }
  }

  // Navigate to patient details
  void viewPatientDetails(PatientData patient) {
    PetientDetailsBottomSheet().showPatientDetailsBottomSheet(patient);
  }

  // Get formatted entry date
  String getFormattedDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  // Get patient type color
  Color getPatientTypeColor(String patientType) {
    switch (patientType.toLowerCase()) {
      case 'emergency':
        return AppColor.errorColor;
      case 'normal':
        return AppColor.successColor;
      default:
        return AppColor.primaryColor;
    }
  }

  // Get gender icon
  IconData getGenderIcon(String gender) {
    switch (gender.toLowerCase()) {
      case 'male':
        return Icons.male;
      case 'female':
        return Icons.female;
      default:
        return Icons.person;
    }
  }
}
