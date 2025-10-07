import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/my_appbar.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/screens/receptionist_role/petient_registration/create_patient_registration/controller/create_patient_registration_controller.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/app_manager/myButton.dart';

class CreatePatientRegistrationView
    extends BasePage<CreatePatientRegistrationController> {
  const CreatePatientRegistrationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      appBar: MyAppbar(
        title: Get.arguments != null
            ? 'Edit Patient Registration'
            : 'Create Patient Registration',
      ),
      body: Obx(
        () => controller.isLoading
            ? const Center(
                child: CircularProgressIndicator(color: AppColor.primaryColor),
              )
            : _buildForm(context),
      ),
    );
  }

  Widget _buildForm(context) {
    return SingleChildScrollView(
      padding: AppPaddings.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Personal Information Section
          _buildSectionHeader('Personal Information'),
          _buildCustomTextField(
            context,
            controller: controller.patientNameController,
            hintText: 'Enter patient name',
            headerText: 'Patient Name *',
            prefixIcon: const Icon(Icons.person, color: AppColor.textTertiary),
          ),
          Spacing.h(12),
          _buildCustomTextField(
            context,
            controller: controller.fatherNameController,
            hintText: 'Enter father/husband name',
            headerText: 'Father/Husband Name',
            prefixIcon: const Icon(
              Icons.family_restroom,
              color: AppColor.textTertiary,
            ),
          ),
          Spacing.h(12),
          _buildCustomTextField(
            context,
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
                child: _buildCustomTextField(
                  context,
                  controller: controller.mobileNoController,
                  hintText: 'Enter mobile number',
                  headerText: 'Mobile Number *',
                  prefixIcon: const Icon(
                    Icons.phone,
                    color: AppColor.textTertiary,
                  ),
                  keyboardType: TextInputType.phone,
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildCustomTextField(
                  context,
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
          _buildCustomTextField(
            context,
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
                    if (value != null)
                      controller.selectedMaritalStatus.value = value;
                  },
                ),
              ),
            ],
          ),
          Spacing.h(12),
          _buildDropdownField(
            headerText: 'Patient Type',
            value: controller.selectedPatientType.value,
            items: controller.patientTypeOptions,
            onChanged: (String? value) {
              if (value != null) controller.selectedPatientType.value = value;
            },
          ),
          Spacing.h(24),
          // Identification Section
          _buildSectionHeader('Identification'),
          Row(
            children: [
              Expanded(
                child: _buildCustomTextField(
                  context,
                  controller: controller.aadharNoController,
                  hintText: 'Enter Aadhar number',
                  headerText: 'Aadhar Number',
                  prefixIcon: const Icon(
                    Icons.badge,
                    color: AppColor.textTertiary,
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildCustomTextField(
                  context,
                  controller: controller.aayushmanIdNoController,
                  hintText: 'Enter Aayushman ID',
                  headerText: 'Aayushman ID',
                  prefixIcon: const Icon(
                    Icons.local_hospital,
                    color: AppColor.textTertiary,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(24),
          // Medical Information Section
          _buildSectionHeader('Medical Information'),
          _buildCustomTextField(
            context,
            controller: controller.symptomsController,
            hintText: 'Enter symptoms',
            headerText: 'Symptoms *',
            prefixIcon: const Icon(Icons.sick, color: AppColor.textTertiary),
            maxLine: 2,
          ),
          Spacing.h(12),
          Row(
            children: [
              Expanded(
                child: _buildCustomTextField(
                  context,
                  controller: controller.drNameController,
                  hintText: 'Enter doctor name',
                  headerText: 'Doctor Name',
                  prefixIcon: const Icon(
                    Icons.local_hospital,
                    color: AppColor.textTertiary,
                  ),
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildCustomTextField(
                  context,
                  controller: controller.depNameController,
                  hintText: 'Enter department name',
                  headerText: 'Department',
                  prefixIcon: const Icon(
                    Icons.business,
                    color: AppColor.textTertiary,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(24),
          // Payment Information Section
          _buildSectionHeader('Payment Information'),
          Row(
            children: [
              Expanded(
                child: _buildCustomTextField(
                  context,
                  controller: controller.feeController,
                  hintText: 'Enter fee amount',
                  headerText: 'Fee *',
                  prefixIcon: const Icon(
                    Icons.currency_rupee,
                    color: AppColor.textTertiary,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildCustomTextField(
                  context,
                  controller: controller.discountController,
                  hintText: 'Enter discount',
                  headerText: 'Discount',
                  prefixIcon: const Icon(
                    Icons.discount,
                    color: AppColor.textTertiary,
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(12),
          _buildCustomTextField(
            context,
            controller: controller.netAmountController,
            hintText: 'Net amount',
            headerText: 'Net Amount',
            prefixIcon: const Icon(
              Icons.calculate,
              color: AppColor.textTertiary,
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            enabled: false,
          ),
          Spacing.h(12),
          _buildDropdownField(
            headerText: 'Payment Type',
            value: controller.selectedPayType.value,
            items: controller.payTypeOptions,
            onChanged: (String? value) {
              if (value != null) controller.selectedPayType.value = value;
            },
          ),
          Spacing.h(32),
          // Action Buttons
          MyButton(
            title: Get.arguments != null
                ? 'Update Patient'
                : 'Register Patient',
            color: AppColor.primaryColor,
            textColor: AppColor.surfaceColor,
            onPress: controller.savePatient,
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

  Widget _buildCustomTextField(
    context, {
    required TextEditingController controller,
    required String hintText,
    required String headerText,
    Widget? prefixIcon,
    int? maxLine,
    TextInputType? keyboardType,
    bool? enabled,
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
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            onSubmitted: (value) => FocusScope.of(context).unfocus(),
            decoration: InputDecoration(
              hintText: hintText,
              prefixIcon: prefixIcon,
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 16, v: 16),
            ),
            maxLines: maxLine ?? 1,
            keyboardType: keyboardType,
            enabled: enabled ?? true,
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String headerText,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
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
          padding: AppPaddings.symmetric(h: 12, v: 12),
          decoration: BoxDecoration(
            color: AppColor.cardColor,
            borderRadius: AppRadius.all(12),
            border: Border.all(color: AppColor.borderColor, width: 1),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              items: items
                  .map(
                    (item) => DropdownMenuItem(
                      value: item,
                      child: Text(
                        item,
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textPrimary,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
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
}
