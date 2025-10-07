import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/ipd_model.dart';
import 'package:hms/data_model/room_model.dart';
import 'package:hms/screens/receptionist_role/ipd_registration/create_ipd_registration/service/create_ipd_service.dart';
import 'package:hms/app_manager/utils/app_color.dart';

class CreateIpdController extends BaseController {
  final CreateIpdService _service = CreateIpdService();

  // Form controllers
  final TextEditingController patientNameController = TextEditingController();
  final TextEditingController fatherNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController mobileNoController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController occupationController = TextEditingController();
  final TextEditingController aadharNoController = TextEditingController();
  final TextEditingController aayushmanIdNoController = TextEditingController();
  final TextEditingController admitDateController = TextEditingController();
  final TextEditingController admitTimeController = TextEditingController();
  final TextEditingController opdNoController = TextEditingController();
  final TextEditingController ipdNoController = TextEditingController();
  final TextEditingController drNameController = TextEditingController();
  final TextEditingController deptNameController = TextEditingController();
  final TextEditingController payTypeController = TextEditingController();
  final TextEditingController patientTypeController = TextEditingController();
  final TextEditingController refByController = TextEditingController();
  final TextEditingController advanceController = TextEditingController();
  final TextEditingController insuranceCompnyNameController =
      TextEditingController();

  // Form selections
  final RxString selectedGender = 'Male'.obs;
  final RxString selectedMaritalStatus = 'Single'.obs;
  final RxString selectedPatientType = 'Normal'.obs;
  final RxString selectedPayType = 'Cash'.obs;
  final Rx<RoomTypeData?> selectedRoomType = Rx<RoomTypeData?>(null);
  final Rx<RoomTypeData?> selectedRoomBed = Rx<RoomTypeData?>(null);

  // Observable data
  final RxBool isEditMode = false.obs;
  final RxInt ipdId = 0.obs;
  final RxInt drId = 0.obs;
  final RxInt deptId = 0.obs;
  final RxInt roomTypeId = 0.obs;
  final RxInt roomwardId = 0.obs;
  final RxInt insuranceId = 0.obs;
  final RxBool status = true.obs;

  // Room data
  final RxList<RoomTypeData> roomTypes = <RoomTypeData>[].obs;
  final RxList<RoomTypeData> roomBeds = <RoomTypeData>[].obs;

  // Lists for dropdowns
  final List<String> genderOptions = ['Male', 'Female', 'Other'];
  final List<String> maritalStatusOptions = [
    'Single',
    'Married',
    'Divorced',
    'Widowed',
  ];
  final List<String> patientTypeOptions = ['Normal', 'Emergency', 'VIP'];
  final List<String> payTypeOptions = ['Cash', 'Card', 'Online', 'Insurance'];

  late IpdData ipdData;

  @override
  void onInit() {
    super.onInit();
    _loadRoomTypes();
    if (Get.arguments != null) {
      ipdData = Get.arguments ?? IpdData();
      initEditData(ipdData);
    }
  }

  @override
  void onClose() {
    // Dispose controllers
    patientNameController.dispose();
    fatherNameController.dispose();
    addressController.dispose();
    mobileNoController.dispose();
    ageController.dispose();
    occupationController.dispose();
    aadharNoController.dispose();
    aayushmanIdNoController.dispose();
    admitDateController.dispose();
    admitTimeController.dispose();
    opdNoController.dispose();
    ipdNoController.dispose();
    drNameController.dispose();
    deptNameController.dispose();
    payTypeController.dispose();
    patientTypeController.dispose();
    refByController.dispose();
    advanceController.dispose();
    insuranceCompnyNameController.dispose();
    super.onClose();
  }

  // Initialize form with existing IPD data for editing
  void initEditData(IpdData ipdData) {
    isEditMode.value = true;
    ipdId.value = ipdData.ipdId ?? 0;
    drId.value = ipdData.drId ?? 0;
    deptId.value = ipdData.deptId ?? 0;
    roomTypeId.value = ipdData.roomTypeId ?? 0;
    roomwardId.value = ipdData.roomwardId ?? 0;
    insuranceId.value = ipdData.insuranceId ?? 0;
    status.value = ipdData.status ?? true;

    patientNameController.text = ipdData.patientName ?? '';
    fatherNameController.text = ipdData.fatherName ?? '';
    addressController.text = ipdData.address ?? '';
    mobileNoController.text = ipdData.mobileNo ?? '';
    ageController.text = (ipdData.age ?? 0).toString();
    occupationController.text = ipdData.occupation ?? '';
    aadharNoController.text = ipdData.aadharNo ?? '';
    aayushmanIdNoController.text = ipdData.aayushmanIdNo ?? '';
    admitDateController.text = ipdData.admitDate ?? '';
    admitTimeController.text = ipdData.admitTime ?? '';
    opdNoController.text = ipdData.opdNo ?? '';
    ipdNoController.text = ipdData.ipdNo ?? '';
    drNameController.text = ipdData.drName ?? '';
    deptNameController.text = ipdData.deptName ?? '';
    payTypeController.text = ipdData.payType ?? '';
    patientTypeController.text = ipdData.patientType ?? '';
    refByController.text = ipdData.refBy ?? '';
    advanceController.text = (ipdData.advance ?? 0).toString();
    insuranceCompnyNameController.text = ipdData.insuranceCompnyName ?? '';

    selectedGender.value = ipdData.gender ?? 'Male';
    selectedMaritalStatus.value = ipdData.maritalStatus ?? 'Single';
    selectedPatientType.value = ipdData.patientType ?? 'Normal';
    selectedPayType.value = ipdData.payType ?? 'Cash';
  }

  // Load room types for dropdowns
  Future<void> _loadRoomTypes() async {
    try {
      setLoadingState(true);
      final response = await _service.getRoomTypes();

      if (response != null && response.status == 200) {
        // Remove duplicates from room types
        final uniqueRoomTypes = <String, RoomTypeData>{};
        final roomTypeList = response.data ?? [];
        for (var room in roomTypeList) {
          if (room.roomTypeName != null) {
            uniqueRoomTypes[room.roomTypeName!] = room;
          }
        }
        roomTypes.value = uniqueRoomTypes.values.toList();

        // Filter room beds from the same data (those with roomBedNo) and remove duplicates
        final uniqueRoomBeds = <String, RoomTypeData>{};
        final roomBedList = (response.data ?? [])
            .where(
              (room) => room.roomBedNo != null && room.roomBedNo!.isNotEmpty,
            )
            .toList();
        for (var room in roomBedList) {
          if (room.roomBedNo != null) {
            uniqueRoomBeds[room.roomBedNo!] = room;
          }
        }
        roomBeds.value = uniqueRoomBeds.values.toList();
      } else {
        showErrorMessage(title: 'Error', message: 'Failed to load room types');
      }
    } catch (e) {
      showErrorMessage(
        title: 'Error',
        message: 'Failed to load room types: ${e.toString()}',
      );
    } finally {
      setLoadingState(false);
    }
  }

  // Save or update IPD data
  Future<void> saveIpd() async {
    if (!_validateForm()) return;

    setLoadingState(true);

    try {
      final ipdData = IpdData(
        ipdId: isEditMode.value ? ipdId.value : 0,
        drId: drId.value,
        deptId: deptId.value,
        opdNo: opdNoController.text.trim(),
        ipdNo: ipdNoController.text.trim(),
        admitDate: admitDateController.text.trim(),
        admitTime: admitTimeController.text.trim(),
        patientName: patientNameController.text.trim(),
        fatherName: fatherNameController.text.trim(),
        address: addressController.text.trim(),
        age: int.tryParse(ageController.text) ?? 0,
        aadharNo: aadharNoController.text.trim(),
        aayushmanIdNo: aayushmanIdNoController.text.trim(),
        occupation: occupationController.text.trim(),
        gender: selectedGender.value,
        maritalStatus: selectedMaritalStatus.value,
        roomTypeId: selectedRoomType.value?.roomTypeId ?? 0,
        roomwardId: selectedRoomBed.value?.roomwardId ?? 0,
        payType: selectedPayType.value,
        patientType: selectedPatientType.value,
        refBy: refByController.text.trim(),
        advance: double.tryParse(advanceController.text) ?? 0.0,
        status: status.value,
        drName: drNameController.text.trim(),
        deptName: deptNameController.text.trim(),
        roomTypeName: selectedRoomType.value?.roomTypeName,
        roomBedNo: selectedRoomBed.value?.roomBedNo,
        mobileNo: mobileNoController.text.trim(),
        insuranceId: insuranceId.value,
        insuranceCompnyName: insuranceCompnyNameController.text.trim(),
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateIpdData(ipdData);
      } else {
        success = await _service.saveIpdData(ipdData);
      }

      if (success) {
        showSuccessMessage(
          title: 'Success',
          message: isEditMode.value
              ? 'IPD record updated successfully'
              : 'IPD record created successfully',
        );

        // Clear form
        _clearForm();

        // Navigate back
        Get.back(result: true);
      } else {
        showErrorMessage(
          title: 'Error',
          message: isEditMode.value
              ? 'Failed to update IPD record'
              : 'Failed to create IPD record',
        );
      }
    } catch (e) {
      showErrorMessage(
        title: 'Error',
        message: 'An error occurred: ${e.toString()}',
      );
    } finally {
      setLoadingState(false);
    }
  }

  // Validate form
  bool _validateForm() {
    if (patientNameController.text.trim().isEmpty) {
      showErrorMessage(
        title: 'Validation Error',
        message: 'Patient name is required',
      );
      return false;
    }

    if (mobileNoController.text.trim().isEmpty) {
      showErrorMessage(
        title: 'Validation Error',
        message: 'Mobile number is required',
      );
      return false;
    }

    if (ageController.text.trim().isEmpty) {
      showErrorMessage(title: 'Validation Error', message: 'Age is required');
      return false;
    }

    if (admitDateController.text.trim().isEmpty) {
      showErrorMessage(
        title: 'Validation Error',
        message: 'Admit date is required',
      );
      return false;
    }

    if (advanceController.text.trim().isEmpty) {
      showErrorMessage(
        title: 'Validation Error',
        message: 'Advance amount is required',
      );
      return false;
    }

    return true;
  }

  // Clear form
  void _clearForm() {
    patientNameController.clear();
    fatherNameController.clear();
    addressController.clear();
    mobileNoController.clear();
    ageController.clear();
    occupationController.clear();
    aadharNoController.clear();
    aayushmanIdNoController.clear();
    admitDateController.clear();
    admitTimeController.clear();
    opdNoController.clear();
    ipdNoController.clear();
    drNameController.clear();
    deptNameController.clear();
    payTypeController.clear();
    patientTypeController.clear();
    refByController.clear();
    advanceController.clear();
    insuranceCompnyNameController.clear();

    selectedGender.value = 'Male';
    selectedMaritalStatus.value = 'Single';
    selectedPatientType.value = 'Normal';
    selectedPayType.value = 'Cash';
    selectedRoomType.value = null;
    selectedRoomBed.value = null;

    isEditMode.value = false;
    ipdId.value = 0;
    drId.value = 0;
    deptId.value = 0;
    roomTypeId.value = 0;
    roomwardId.value = 0;
    insuranceId.value = 0;
    status.value = true;
  }

  // Set admit date
  void setAdmitDate(DateTime date) {
    admitDateController.text =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  // Set admit time
  void setAdmitTime(TimeOfDay time) {
    admitTimeController.text =
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:00';
  }
}
