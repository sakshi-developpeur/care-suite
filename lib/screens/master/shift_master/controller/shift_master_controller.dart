import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/shift_master_model.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import '../service/shift_master_service.dart';

class ShiftMasterController extends BaseController {
  final ShiftMasterService _service = ShiftMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController shiftNameController = TextEditingController();
  final TextEditingController fromTimeController = TextEditingController();
  final TextEditingController toTimeController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Data lists
  final RxList<ShiftMasterData> shiftMasterList = <ShiftMasterData>[].obs;
  final RxList<ShiftMasterData> filteredShiftMasterList = <ShiftMasterData>[].obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<ShiftMasterData?> selectedShift = Rx<ShiftMasterData?>(null);
  
  // Reactive variables for time display
  final RxString fromTimeDisplay = ''.obs;
  final RxString toTimeDisplay = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchShiftMasterData();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    shiftNameController.dispose();
    fromTimeController.dispose();
    toTimeController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch shift master data
  Future<void> fetchShiftMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getShiftMasterData();
      if (response != null) {
        shiftMasterList.value = response.data;
        filteredShiftMasterList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching shift master data: $e');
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
      filteredShiftMasterList.value = shiftMasterList;
    } else {
      filteredShiftMasterList.value = shiftMasterList.where((shift) {
        return (shift.shiftName?.toLowerCase().contains(query) ?? false) ||
               (shift.shifTimeStart?.toLowerCase().contains(query) ?? false) ||
               (shift.shiftTimeEnd?.toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    _applySearch();
  }

  Future<void> refreshData() async {
    await fetchShiftMasterData();
  }

  // Validation methods
  String? validateShiftName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter shift name';
    }
    return null;
  }

  String? validateFromTime(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select from time';
    }
    return null;
  }

  String? validateToTime(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select to time';
    }
    return null;
  }

  // Time picker methods
  Future<void> selectFromTime() async {
    print('selectFromTime called');
    try {
      // Parse current time if available
      TimeOfDay? initialTime;
      if (fromTimeController.text.isNotEmpty) {
        final parts = fromTimeController.text.split(':');
        if (parts.length == 2) {
          initialTime = TimeOfDay(
            hour: int.parse(parts[0]),
            minute: int.parse(parts[1]),
          );
        }
      }
      
      final TimeOfDay? picked = await showTimePicker(
        context: Get.context!,
        initialTime: initialTime ?? TimeOfDay.now(),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: AppColor.primaryColor,
                onPrimary: AppColor.surfaceColor,
                onSurface: AppColor.textPrimary,
              ),
            ),
            child: child!,
          );
        },
      );
      
      if (picked != null) {
        final timeString = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
        print('From time selected: $timeString');
        fromTimeController.text = timeString;
        fromTimeDisplay.value = timeString;
      }
    } catch (e) {
      print('Error in selectFromTime: $e');
    }
  }

  Future<void> selectToTime() async {
    print('selectToTime called');
    try {
      // Parse current time if available
      TimeOfDay? initialTime;
      if (toTimeController.text.isNotEmpty) {
        final parts = toTimeController.text.split(':');
        if (parts.length == 2) {
          initialTime = TimeOfDay(
            hour: int.parse(parts[0]),
            minute: int.parse(parts[1]),
          );
        }
      }
      
      final TimeOfDay? picked = await showTimePicker(
        context: Get.context!,
        initialTime: initialTime ?? TimeOfDay.now(),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: AppColor.primaryColor,
                onPrimary: AppColor.surfaceColor,
                onSurface: AppColor.textPrimary,
              ),
            ),
            child: child!,
          );
        },
      );
      
      if (picked != null) {
        final timeString = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
        print('To time selected: $timeString');
        toTimeController.text = timeString;
        toTimeDisplay.value = timeString;
      }
    } catch (e) {
      print('Error in selectToTime: $e');
    }
  }

  // Save Shift Master
  Future<void> saveShiftMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      final shiftMasterData = ShiftMasterData(
        shiftId: isEditMode.value ? selectedShift.value?.shiftId : 0,
        shiftName: shiftNameController.text.trim(),
        shiftCreatedDate: DateTime.now().toIso8601String().split('T')[0], // Current date in YYYY-MM-DD format
        shiftTimeTable: 'default',
        shifTimeStart: fromTimeController.text.trim(),
        shiftTimeEnd: toTimeController.text.trim(),
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateShiftMaster(shiftMasterData);
      } else {
        success = await _service.saveShiftMaster(shiftMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Shift Master updated successfully' 
            : 'Shift Master saved successfully'
        );
        _clearForm();
        await fetchShiftMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Shift Master' 
            : 'Failed to save Shift Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit shift
  void editShift(ShiftMasterData shift) {
    selectedShift.value = shift;
    isEditMode.value = true;
    
    // Populate form with shift data
    shiftNameController.text = shift.shiftName ?? '';
    fromTimeController.text = shift.shifTimeStart ?? '';
    toTimeController.text = shift.shiftTimeEnd ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    shiftNameController.clear();
    fromTimeController.clear();
    toTimeController.clear();
    fromTimeDisplay.value = '';
    toTimeDisplay.value = '';
    isEditMode.value = false;
    selectedShift.value = null;
  }
}
