import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hms/app_manager/my_appbar.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/screens/receptionist_role/ipd_registration/create_ipd_registration/controller/create_ipd_controller.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/myButton.dart';

class CreateIpdView extends BasePage<CreateIpdController> {
  const CreateIpdView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      appBar: MyAppbar(
        title: controller.isEditMode.value
            ? 'Update IPD Registration'
            : 'Create IPD Registration',
      ),
      body: Obx(
        () => controller.isLoading
            ? const Center(
                child: CircularProgressIndicator(color: AppColor.primaryColor),
              )
            : _buildForm(),
      ),
    );
  }

  Widget _buildForm() {
    return SingleChildScrollView(
      padding: AppPaddings.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Patient Information Section
          _buildSectionHeader('Patient Information'),
          _buildTextField(
            controller: controller.patientNameController,
            hintText: 'Enter patient name',
            headerText: 'Patient Name *',
            prefixIcon: const Icon(Icons.person, color: AppColor.textTertiary),
          ),
          Spacing.h(12),
          _buildTextField(
            controller: controller.fatherNameController,
            hintText: 'Enter father/husband name',
            headerText: 'Father/Husband Name',
            prefixIcon: const Icon(
              Icons.family_restroom,
              color: AppColor.textTertiary,
            ),
          ),
          Spacing.h(12),
          _buildTextField(
            controller: controller.addressController,
            hintText: 'Enter address',
            headerText: 'Address',
            prefixIcon: const Icon(Icons.home, color: AppColor.textTertiary),
            maxLine: 2,
          ),
          Spacing.h(12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: controller.mobileNoController,
                  hintText: 'Enter mobile number',
                  headerText: 'Mobile Number *',
                  maxLine: 1,
                  prefixIcon: const Icon(
                    Icons.phone,
                    color: AppColor.textTertiary,
                  ),
                  keyboardType: TextInputType.phone,
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildTextField(
                  controller: controller.ageController,
                  hintText: 'Enter age',
                  headerText: 'Age *',
                  prefixIcon: const Icon(
                    Icons.cake,
                    color: AppColor.textTertiary,
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          Spacing.h(12),
          _buildTextField(
            controller: controller.occupationController,
            hintText: 'Enter occupation',
            headerText: 'Occupation',
            prefixIcon: const Icon(Icons.work, color: AppColor.textTertiary),
          ),
          Spacing.h(12),
          Row(
            children: [
              Expanded(
                child: _buildDropdownField(
                  headerText: 'Gender',
                  value: controller.selectedGender.value,
                  items: controller.genderOptions,
                  onChanged: (String? value) {
                    if (value != null) controller.selectedGender.value = value;
                  },
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildDropdownField(
                  headerText: 'Marital Status',
                  value: controller.selectedMaritalStatus.value,
                  items: controller.maritalStatusOptions,
                  onChanged: (String? value) {
                    if (value != null) {
                      controller.selectedMaritalStatus.value = value;
                    }
                  },
                ),
              ),
            ],
          ),
          Spacing.h(12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: controller.aadharNoController,
                  hintText: 'Enter Aadhar number',
                  headerText: 'Aadhar Number',
                  maxLine: 1,
                  prefixIcon: const Icon(
                    Icons.badge,
                    color: AppColor.textTertiary,
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildTextField(
                  controller: controller.aayushmanIdNoController,
                  hintText: 'Enter Aayushman ID',
                  headerText: 'Aayushman ID',
                  maxLine: 1,
                  prefixIcon: const Icon(
                    Icons.local_hospital,
                    color: AppColor.textTertiary,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(24),

          // Admission Information Section
          _buildSectionHeader('Admission Information'),
          Row(
            children: [
              Expanded(
                child: _buildDateField(
                  controller: controller.admitDateController,
                  headerText: 'Admit Date *',
                  prefixIcon: const Icon(
                    Icons.calendar_today,
                    color: AppColor.textTertiary,
                  ),
                  onTap: _selectAdmitDate,
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildTimeField(
                  controller: controller.admitTimeController,
                  headerText: 'Admit Time',
                  prefixIcon: const Icon(
                    Icons.access_time,
                    color: AppColor.textTertiary,
                  ),
                  onTap: _selectAdmitTime,
                ),
              ),
            ],
          ),
          Spacing.h(12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: controller.opdNoController,
                  hintText: 'Enter OPD number',
                  headerText: 'OPD Number',
                  prefixIcon: const Icon(
                    Icons.confirmation_number,
                    color: AppColor.textTertiary,
                  ),
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildTextField(
                  controller: controller.ipdNoController,
                  hintText: 'Enter IPD number',
                  headerText: 'IPD Number',
                  prefixIcon: const Icon(
                    Icons.confirmation_number,
                    color: AppColor.textTertiary,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: controller.drNameController,
                  hintText: 'Enter doctor name',
                  headerText: 'Doctor Name',
                  maxLine: 1,
                  prefixIcon: const Icon(
                    Icons.local_hospital,
                    color: AppColor.textTertiary,
                  ),
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildTextField(
                  controller: controller.deptNameController,
                  hintText: 'Enter department name',
                  headerText: 'Department',
                  maxLine: 1,
                  prefixIcon: const Icon(
                    Icons.business,
                    color: AppColor.textTertiary,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(12),
          Obx(
            () => _buildDropdownField(
              headerText: 'Room Type',
              value:
                  controller.selectedRoomType.value?.roomTypeName ??
                  'Select Room Type',
              items: controller.roomTypes.value
                  .map((room) => room.roomTypeName ?? '')
                  .toList(),
              onChanged: (String? value) {
                if (value != null && value != 'Select Room Type') {
                  final selected = controller.roomTypes.value.firstWhere(
                    (room) => room.roomTypeName == value,
                  );
                  controller.selectedRoomType.value = selected;
                } else {
                  controller.selectedRoomType.value = null;
                }
              },
            ),
          ),
          Spacing.h(12),
          Obx(
            () => _buildDropdownField(
              headerText: 'Room Bed',
              value:
                  controller.selectedRoomBed.value?.roomBedNo ??
                  'Select Room Bed',
              items: controller.roomBeds.value
                  .map((room) => room.roomBedNo ?? '')
                  .toList(),
              onChanged: (String? value) {
                if (value != null && value != 'Select Room Bed') {
                  final selected = controller.roomBeds.value.firstWhere(
                    (room) => room.roomBedNo == value,
                  );
                  controller.selectedRoomBed.value = selected;
                } else {
                  controller.selectedRoomBed.value = null;
                }
              },
            ),
          ),
          Spacing.h(24),

          // Payment Information Section
          _buildSectionHeader('Payment Information'),
          Row(
            children: [
              Expanded(
                child: _buildDropdownField(
                  headerText: 'Patient Type',
                  value: controller.selectedPatientType.value,
                  items: controller.patientTypeOptions,
                  onChanged: (String? value) {
                    if (value != null)
                      controller.selectedPatientType.value = value;
                  },
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildDropdownField(
                  headerText: 'Payment Type',
                  value: controller.selectedPayType.value,
                  items: controller.payTypeOptions,
                  onChanged: (String? value) {
                    if (value != null) controller.selectedPayType.value = value;
                  },
                ),
              ),
            ],
          ),
          Spacing.h(12),
          _buildTextField(
            controller: controller.refByController,
            hintText: 'Enter reference',
            headerText: 'Referred By',
            prefixIcon: const Icon(
              Icons.person_add,
              color: AppColor.textTertiary,
            ),
          ),
          Spacing.h(12),
          _buildTextField(
            controller: controller.advanceController,
            hintText: 'Enter advance amount',
            headerText: 'Advance Amount *',
            prefixIcon: const Icon(
              Icons.currency_rupee,
              color: AppColor.textTertiary,
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          Spacing.h(12),
          _buildTextField(
            controller: controller.insuranceCompnyNameController,
            hintText: 'Enter insurance company name',
            headerText: 'Insurance Company',
            prefixIcon: const Icon(
              Icons.security,
              color: AppColor.textTertiary,
            ),
          ),
          Spacing.h(32),

          // Action Buttons
          MyButton(
            title: controller.isEditMode.value ? 'Update IPD' : 'Create IPD',
            color: AppColor.primaryColor,
            textColor: AppColor.surfaceColor,
            onPress: controller.saveIpd,
          ),
          Spacing.h(16),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: AppPaddings.only(bottom: 12),
      child: Text(
        title,
        style: MyTextTheme.largeBCB.copyWith(color: AppColor.primaryColor),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required String headerText,
    Widget? prefixIcon,
    int? maxLine,
    TextInputType? keyboardType,
    bool? enabled,
  }) {
    return MyTextField(
      controller: controller,
      hintText: hintText,
      headerText: headerText,

      prefixIcon: prefixIcon,
      maxLine: maxLine,
      keyboardType: keyboardType,
      enabled: enabled,
      borderRadius: AppRadius.all(12),
      filled: true,
      filledColor: AppColor.cardColor,
    );
  }

  Widget _buildDropdownField({
    required String headerText,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    // Remove duplicates while preserving order
    final uniqueItems = <String>{};
    final distinctItems = items.where((item) => uniqueItems.add(item)).toList();

    // Determine the actual value to display
    String displayValue = value;
    bool valueExists = distinctItems.contains(value);

    // If the value doesn't exist in the list, use the placeholder
    if (!valueExists && value != 'Select ${headerText.split(' ')[0]}') {
      displayValue = 'Select ${headerText.split(' ')[0]}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            headerText,
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryLight),
          ),
        ),
        Spacing.h(5),
        Container(
          padding: AppPaddings.symmetric(h: 12, v: 12),
          decoration: BoxDecoration(
            color: AppColor.cardColor,
            borderRadius: AppRadius.all(12),
            border: Border.all(color: AppColor.borderColor, width: 1),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: displayValue,
              items: [
                // Placeholder item
                DropdownMenuItem(
                  value: 'Select ${headerText.split(' ')[0]}',
                  child: Text(
                    'Select ${headerText.split(' ')[0]}',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textTertiary,
                    ),
                  ),
                ),
                // Actual items
                ...distinctItems.map(
                  (item) => DropdownMenuItem(
                    value: item,
                    child: Text(
                      item,
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textPrimary,
                      ),
                    ),
                  ),
                ),
              ],
              onChanged: (String? newValue) {
                // Only call onChanged if a real item was selected (not the placeholder)
                if (newValue != null &&
                    newValue != 'Select ${headerText.split(' ')[0]}') {
                  onChanged(newValue);
                } else if (newValue == 'Select ${headerText.split(' ')[0]}') {
                  // Handle clearing the selection
                  onChanged(null);
                }
              },
              isExpanded: true,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColor.textTertiary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String headerText,
    Widget? prefixIcon,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            headerText,
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryLight),
          ),
        ),
        Spacing.h(5),
        Container(
          decoration: BoxDecoration(
            color: AppColor.cardColor,
            borderRadius: AppRadius.all(12),
            border: Border.all(color: AppColor.borderColor, width: 1),
          ),
          child: TextField(
            controller: controller,
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Select date',
              prefixIcon: prefixIcon,
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 16, v: 16),
            ),
            onTap: onTap,
          ),
        ),
      ],
    );
  }

  Widget _buildTimeField({
    required TextEditingController controller,
    required String headerText,
    Widget? prefixIcon,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            headerText,
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryLight),
          ),
        ),
        Spacing.h(5),
        Container(
          decoration: BoxDecoration(
            color: AppColor.cardColor,
            borderRadius: AppRadius.all(12),
            border: Border.all(color: AppColor.borderColor, width: 1),
          ),
          child: TextField(
            controller: controller,
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Select time',
              prefixIcon: prefixIcon,
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 16, v: 16),
            ),
            onTap: onTap,
          ),
        ),
      ],
    );
  }

  // Select admit date
  void _selectAdmitDate() async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      controller.setAdmitDate(picked);
    }
  }

  // Select admit time
  void _selectAdmitTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      controller.setAdmitTime(picked);
    }
  }
}
