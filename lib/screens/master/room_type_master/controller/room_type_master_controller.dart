import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/data_model/room_type_master_model.dart';
import '../service/room_type_master_service.dart';

class RoomTypeMasterController extends BaseController {
  final RoomTypeMasterService _service = RoomTypeMasterService();

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form Controllers
  final TextEditingController roomTypeNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  // Data lists
  final RxList<RoomTypeMasterData> roomTypeMasterList = <RoomTypeMasterData>[].obs;
  final RxList<RoomTypeMasterData> filteredRoomTypeMasterList = <RoomTypeMasterData>[].obs;
  
  // Edit mode variables
  final RxBool isEditMode = false.obs;
  final Rx<RoomTypeMasterData?> selectedRoomType = Rx<RoomTypeMasterData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchRoomTypeMasterData();
    // Listen to search changes
    searchController.addListener(_onSearchChanged);
  }

  @override
  void onClose() {
    roomTypeNameController.dispose();
    descriptionController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Fetch room type master data
  Future<void> fetchRoomTypeMasterData() async {
    try {
      setLoadingState(true);
      final response = await _service.getRoomTypeMasterData();
      if (response != null) {
        roomTypeMasterList.value = response.data;
        filteredRoomTypeMasterList.value = response.data;
      }
    } catch (e) {
      showErrorMessage(message: 'Error fetching room type master data: $e');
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
      filteredRoomTypeMasterList.value = roomTypeMasterList;
    } else {
      filteredRoomTypeMasterList.value = roomTypeMasterList.where((roomType) {
        return (roomType.roomTypeName?.toLowerCase().contains(query) ?? false) ||
               (roomType.description?.toLowerCase().contains(query) ?? false);
      }).toList();
    }
  }

  void clearSearch() {
    searchController.clear();
    _applySearch();
  }

  Future<void> refreshData() async {
    await fetchRoomTypeMasterData();
  }

  // Validation methods
  String? validateRoomTypeName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter room type name';
    }
    return null;
  }

  String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter description';
    }
    return null;
  }

  // Save Room Type Master
  Future<void> saveRoomTypeMaster() async {
    if (!formKey.currentState!.validate()) {
      showErrorMessage(message: 'Please fill all required fields.');
      return;
    }

    try {
      setLoadingState(true);

      final roomTypeMasterData = RoomTypeMasterData(
        roomTypeId: isEditMode.value ? selectedRoomType.value?.roomTypeId : 0,
        roomTypeName: roomTypeNameController.text.trim(),
        description: descriptionController.text.trim(),
      );

      bool success;
      if (isEditMode.value) {
        success = await _service.updateRoomTypeMaster(roomTypeMasterData);
      } else {
        success = await _service.saveRoomTypeMaster(roomTypeMasterData);
      }

      if (success) {
        showSuccessMessage(
          message: isEditMode.value 
            ? 'Room Type Master updated successfully' 
            : 'Room Type Master saved successfully'
        );
        _clearForm();
        await fetchRoomTypeMasterData();
      } else {
        showErrorMessage(
          message: isEditMode.value 
            ? 'Failed to update Room Type Master' 
            : 'Failed to save Room Type Master'
        );
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred: $e');
    } finally {
      setLoadingState(false);
    }
  }

  // Edit room type
  void editRoomType(RoomTypeMasterData roomType) {
    selectedRoomType.value = roomType;
    isEditMode.value = true;
    
    // Populate form with room type data
    roomTypeNameController.text = roomType.roomTypeName ?? '';
    descriptionController.text = roomType.description ?? '';
  }

  // Cancel edit
  void cancelEdit() {
    _clearForm();
  }

  // Clear form
  void _clearForm() {
    roomTypeNameController.clear();
    descriptionController.clear();
    isEditMode.value = false;
    selectedRoomType.value = null;
  }
}
