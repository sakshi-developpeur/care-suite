import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/room_master_model.dart';
import 'package:hms/data_model/room_type_master_model.dart';
import '../service/room_master_service.dart';
import '../../room_type_master/service/room_type_master_service.dart';

class RoomMasterController extends BaseController {
  final RoomMasterService _service = RoomMasterService();
  final RoomTypeMasterService _roomTypeService = RoomTypeMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController bedNoController = TextEditingController();
  final TextEditingController chargesController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Dropdown values
  final RxString selectedRoomType = ''.obs;

  // Data lists
  final RxList<RoomMasterData> roomMasterList = <RoomMasterData>[].obs;
  final RxList<RoomMasterData> filteredRoomMasterList = <RoomMasterData>[].obs;
  final RxList<RoomTypeMasterData> roomTypeList = <RoomTypeMasterData>[].obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<RoomMasterData?> selectedRoom = Rx<RoomMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchRoomMasterData();
    fetchRoomTypeData();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    bedNoController.dispose();
    chargesController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch room master data
  Future<void> fetchRoomMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getRoomMasterData();
      if (response != null) {
        roomMasterList.value = response.data;
        filteredRoomMasterList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching room master data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Fetch room type data for dropdown
  Future<void> fetchRoomTypeData() async {
    try {
      final response = await _roomTypeService.getRoomTypeMasterData();
      if (response != null) {
        roomTypeList.value = response.data;
      }
    } catch (e) {
      print('Error fetching room type data: $e');
    }
  }

  // Search functionality
  void _onSearchChanged() {
    _applySearch();
  }

  void _applySearch() {
    final query = searchController.text.toLowerCase();
    if (query.isEmpty) {
      filteredRoomMasterList.value = roomMasterList;
    } else {
      filteredRoomMasterList.value = roomMasterList.where((room) {
        return (room.roomTypeName?.toLowerCase().contains(query) ?? false) ||
               (room.roomBedNo?.toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    _applySearch();
  }

  Future<void> refreshData() async {
    await fetchRoomMasterData();
    await fetchRoomTypeData();
  }

  // Validation methods
  String? validateBedNo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter bed number';
    }
    return null;
  }

  String? validateCharges(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter charges';
    }
    if (double.tryParse(value) == null) {
      return 'Please enter a valid number';
    }
    if (double.parse(value) < 0) {
      return 'Charges cannot be negative';
    }
    return null;
  }

  String? validateRoomType(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select room type';
    }
    return null;
  }

  // Save Room Master
  Future<void> saveRoomMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      // Find the room type ID from the selected room type name
      int roomTypeId = 0;
      try {
        final selectedRoomTypeData = roomTypeList.firstWhere(
          (roomType) => roomType.roomTypeName == selectedRoomType.value
        );
        roomTypeId = selectedRoomTypeData.roomTypeId ?? 0;
      } catch (e) {
        print('Room type not found: ${selectedRoomType.value}');
        roomTypeId = 0;
      }

      final roomMasterData = RoomMasterData(
        roomwardId: isEditMode.value ? selectedRoom.value?.roomwardId : 0,
        roomTypeId: roomTypeId,
        roomTypeName: selectedRoomType.value,
        roomBedNo: bedNoController.text.trim(),
        roomBedCharge: double.tryParse(chargesController.text.trim()) ?? 0.0,
        roomStatus: true,
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateRoomMaster(roomMasterData);
      } else {
        success = await _service.saveRoomMaster(roomMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Room Master updated successfully' 
            : 'Room Master saved successfully'
        );
        _clearForm();
        await fetchRoomMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Room Master' 
            : 'Failed to save Room Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit room
  void editRoom(RoomMasterData room) {
    selectedRoom.value = room;
    isEditMode.value = true;
    
    // Populate form with room data
    selectedRoomType.value = room.roomTypeName ?? '';
    bedNoController.text = room.roomBedNo ?? '';
    chargesController.text = room.roomBedCharge?.toString() ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    selectedRoomType.value = '';
    bedNoController.clear();
    chargesController.clear();
    isEditMode.value = false;
    selectedRoom.value = null;
  }
}
