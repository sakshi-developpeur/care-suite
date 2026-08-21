import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/doctor_model.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import '../service/doctor_service.dart';

class DoctorController extends BaseController {
  final DoctorService _service = DoctorService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text Controllers
  final TextEditingController drNameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController contactNoController = TextEditingController();
  final TextEditingController licenceNoController = TextEditingController();
  final TextEditingController specializationController = TextEditingController();
  final TextEditingController consultancyChargeController = TextEditingController();
  final TextEditingController doctorChargeController = TextEditingController();
  final TextEditingController joiningDateController = TextEditingController();
  final TextEditingController relievingDateController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Observable Variables
  final RxList<DoctorData> doctorList = <DoctorData>[].obs;
  final RxList<DoctorData> filteredDoctorList = <DoctorData>[].obs;
  final RxList<DepartmentData> departmentList = <DepartmentData>[].obs;
  final RxString selectedDepartment = ''.obs;
  final RxString selectedGender = ''.obs;
  final RxList<String> selectedQualifications = <String>[].obs;
  final RxString searchQuery = ''.obs;

  // Edit Mode Variables
  final RxBool isEditMode = false.obs;
  final Rx<DoctorData?> selectedDoctor = Rx<DoctorData?>(null);

  // Qualification Options
  final List<String> qualificationOptions = [
    'MBBS',
    'MD',
    'DM',
    'BAMS',
    'BHMS',
    'BDS',
    'MDS',
    'MS',
    'MCh',
    'DNB',
    'MRCP',
    'FRCS',
    'MRCS',
    'DGO',
    'DCH',
    'DCP',
    'DMRD',
    'DMRT',
    'DLO',
    'DORL',
    'DPM',
    'DPMR',
    'DVL',
    'Dermatology',
    'Cardiology',
    'Neurology',
    'Oncology',
    'Pediatrics',
    'Gynecology',
    'Orthopedics',
    'Psychiatry',
    'Radiology',
    'Anesthesiology',
    'Pathology',
    'Microbiology',
    'Biochemistry',
    'Forensic Medicine',
    'Community Medicine',
    'General Medicine',
    'General Surgery',
  ];

  // Gender Options
  final List<String> genderOptions = ['Male', 'Female', 'Other'];

  @override
  void onInit() {
    super.onInit();
    fetchDoctors();
    fetchDepartments();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    drNameController.dispose();
    ageController.dispose();
    addressController.dispose();
    contactNoController.dispose();
    licenceNoController.dispose();
    specializationController.dispose();
    consultancyChargeController.dispose();
    doctorChargeController.dispose();
    joiningDateController.dispose();
    relievingDateController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Date picker method
  Future<void> selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: AppColor.surfaceColor,
              surface: AppColor.surfaceColor,
              onSurface: AppColor.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      // Format as yy-mm-dd
      final formattedDate = '${picked.year.toString().substring(2)}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      controller.text = formattedDate;
    }
  }

  // Fetch doctors
  Future<void> fetchDoctors() async {
    try {
      setLoadingState(true);
      final response = await _service.getDoctors();
      if (response != null) {
        doctorList.value = response.data;
        filteredDoctorList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to fetch doctors');
    } finally {
      setLoadingState(false);
    }
  }

  // Fetch departments
  Future<void> fetchDepartments() async {
    try {
      final response = await _service.getDepartmentsByGrade('A');
      if (response != null) {
        departmentList.value = response.data;
      }
    } catch (e) {
      print('Error fetching departments: $e');
    }
  }

  // Search functionality
  void _onSearchChanged() {
    searchQuery.value = searchController.text.toLowerCase();
    _filterDoctors();
  }

  void _filterDoctors() {
    if (searchQuery.value.isEmpty) {
      filteredDoctorList.value = doctorList;
    } else {
      filteredDoctorList.value = doctorList.where((doctor) {
        return (doctor.drName?.toLowerCase().contains(searchQuery.value) ?? false) ||
               (doctor.depName?.toLowerCase().contains(searchQuery.value) ?? false) ||
               (doctor.doctorSpecialization?.toLowerCase().contains(searchQuery.value) ?? false) ||
               (doctor.doctorRegNo?.toLowerCase().contains(searchQuery.value) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredDoctorList.value = doctorList;
  }

  // Save doctor
  Future<void> saveDoctor() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (selectedDepartment.value.isEmpty) {
      showErrorMessage(message: 'Please select a department');
      return;
    }

    if (selectedGender.value.isEmpty) {
      showErrorMessage(message: 'Please select gender');
      return;
    }

    if (selectedQualifications.isEmpty) {
      showErrorMessage(message: 'Please select at least one qualification');
      return;
    }

    try {
      setLoadingState(true);
      final doctorData = DoctorData(
        drId: isEditMode.value ? selectedDoctor.value?.drId : 0,
        deptId: getSelectedDepartmentId(),
        doctorRegNo: '', // Empty string as requested
        drName: drNameController.text.trim(),
         gender: selectedGender.value.toLowerCase(),
        age: int.tryParse(ageController.text.trim()) ?? 0,
        address: addressController.text.trim(),
        contactNo: contactNoController.text.trim(),
        licenceNo: licenceNoController.text.trim(),
        doctorSpecialization: specializationController.text.trim(),
        qualification: selectedQualifications.toList(),
        consultancyCharge: double.tryParse(consultancyChargeController.text.trim()) ?? 0.0,
        doctorCharge: double.tryParse(doctorChargeController.text.trim()) ?? 0.0,
        joiningDt: joiningDateController.text.trim(),
        relievingDt: relievingDateController.text.trim().isEmpty ? null : relievingDateController.text.trim(),
        depName: getSelectedDepartmentName(),
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateDoctor(doctorData);
      } else {
        success = await _service.saveDoctor(doctorData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value
              ? 'Doctor updated successfully'
              : 'Doctor saved successfully'
        );
        _clearForm();
        await fetchDoctors();
        _filterDoctors();
      } else {
        showErrorMessage(
          message: isEditMode.value
              ? 'Failed to update doctor'
              : 'Failed to save doctor'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred while saving');
    } finally {
      setLoadingState(false);
    }
  }

  // Get department options
  List<String> getDepartmentOptions() {
    return departmentList.map((dept) => '${dept.deptId} - ${dept.depName}').toList();
  }

  // Get selected department ID
  int getSelectedDepartmentId() {
    if (selectedDepartment.value.isEmpty) return 0;
    final parts = selectedDepartment.value.split(' - ');
    return int.tryParse(parts[0]) ?? 0;
  }

  // Get selected department name
  String getSelectedDepartmentName() {
    if (selectedDepartment.value.isEmpty) return '';
    final parts = selectedDepartment.value.split(' - ');
    return parts.length > 1 ? parts[1] : selectedDepartment.value;
  }

  // Add qualification
  void addQualification(String qualification) {
    if (!selectedQualifications.contains(qualification)) {
      selectedQualifications.add(qualification);
    }
  }

  // Remove qualification
  void removeQualification(String qualification) {
    selectedQualifications.remove(qualification);
  }

  // Clear form
  void _clearForm() {
    drNameController.clear();
    ageController.clear();
    addressController.clear();
    contactNoController.clear();
    licenceNoController.clear();
    specializationController.clear();
    consultancyChargeController.clear();
    doctorChargeController.clear();
    joiningDateController.clear();
    relievingDateController.clear();
    selectedDepartment.value = '';
    selectedGender.value = '';
    selectedQualifications.clear();
    isEditMode.value = false;
    selectedDoctor.value = null;
  }

  // Edit doctor
  void editDoctor(DoctorData doctor) {
    selectedDoctor.value = doctor;
    isEditMode.value = true;

    // Populate form with doctor data
    drNameController.text = doctor.drName ?? '';
    ageController.text = doctor.age?.toString() ?? '';
    addressController.text = doctor.address ?? '';
    contactNoController.text = doctor.contactNo ?? '';
    licenceNoController.text = doctor.licenceNo ?? '';
    specializationController.text = doctor.doctorSpecialization ?? '';
    consultancyChargeController.text = doctor.consultancyCharge?.toString() ?? '';
    doctorChargeController.text = doctor.doctorCharge?.toString() ?? '';
     joiningDateController.text = doctor.joiningDt ?? '';
     relievingDateController.text = doctor.relievingDt ?? '';
     
     // Handle case-insensitive gender matching
     final gender = doctor.gender ?? '';
     if (gender.toLowerCase() == 'male') {
       selectedGender.value = 'Male';
     } else if (gender.toLowerCase() == 'female') {
       selectedGender.value = 'Female';
     } else if (gender.toLowerCase() == 'other') {
       selectedGender.value = 'Other';
     } else {
       selectedGender.value = gender;
     }

    // Set department
    if (doctor.depName != null) {
      final deptMatch = departmentList.firstWhereOrNull(
        (dept) => dept.depName == doctor.depName
      );
      if (deptMatch != null) {
        selectedDepartment.value = '${deptMatch.deptId} - ${deptMatch.depName}';
      }
    }

    // Set qualifications
    selectedQualifications.value = doctor.qualification ?? [];
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Refresh data
  Future<void> refreshData() async {
    await fetchDoctors();
    await fetchDepartments();
    _filterDoctors();
  }
}
