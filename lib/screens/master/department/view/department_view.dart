import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/department_model.dart';
import 'package:lottie/lottie.dart';
import '../controller/department_controller.dart';
import '../../../../app_manager/utils/constant.dart';

class DepartmentView extends BasePage<DepartmentController> {
  const DepartmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      appBar: _buildAppBar(),
      body: Obx(() => controller.isLoading
          ? _buildLoadingView()
          : _buildMainContent()),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Row(
        children: [
          Icon(
            Icons.business,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Department Master',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.surfaceColor),
          ),
        ],
      ),
      backgroundColor: AppColor.primaryColor,
      foregroundColor: AppColor.surfaceColor,
      elevation: 0,
      actions: [
        IconButton(
          onPressed: controller.refreshData,
          icon: const Icon(Icons.refresh),
        ),
      ],
    );
  }

  Widget _buildLoadingView() {
    return Center(
      child: Lottie.asset(
        Constant.loading,
        height: 150.h,
        width: 150.w,
      ),
    );
  }

  Widget _buildMainContent() {
    return SingleChildScrollView(
      padding: AppPaddings.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Form Section
          _buildFormSection(),
          Spacing.h(24.h),
          
          // Search Section
          _buildSearchSection(),
          Spacing.h(16.h),
          
          // Department List
          _buildDepartmentList(),
        ],
      ),
    );
  }

  Widget _buildFormSection() {
    return Container(
      padding: AppPaddings.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => Text(
              controller.isEditMode.value ? 'Edit Department' : 'Add Department',
              style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
            )),
            Spacing.h(20.h),
            
            // Grade Dropdown
            _buildGradeDropdown(),
            Spacing.h(16.h),
            
            // Department Name Input
            MyTextField(
              controller: controller.departmentNameController,
              labelText: 'Department Name',
              hintText: 'e.g., Human Resources, IT, Finance',
              validator: controller.validateDepartmentName,
              prefixIcon: Icon(Icons.business, color: AppColor.primaryLight, size: 20),
            ),
            Spacing.h(16.h),
            
            // Description Input
            MyTextField(
              controller: controller.descriptionController,
              labelText: 'Description',
              hintText: 'Brief description about department...',
              validator: controller.validateDescription,
              prefixIcon: Icon(Icons.description, color: AppColor.primaryLight, size: 20),
              maxLine: 3,
            ),
            Spacing.h(24.h),
            
            // Action Buttons
            Obx(() => Row(
              children: [
                if (controller.isEditMode.value) ...[
                  Expanded(
                    child: MyButton(
                      title: 'Cancel',
                      onPress: controller.cancelEdit,
                      color: AppColor.textTertiary,
                      textColor: AppColor.surfaceColor,
                      suffixIcon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 16),
                    ),
                  ),
                  Spacing.w(16.w),
                ] else ...[
                  Expanded(
                    child: MyButton(
                      title: 'Refresh',
                      onPress: controller.refreshData,
                      color: AppColor.textTertiary,
                      textColor: AppColor.surfaceColor,
                      suffixIcon: Icon(Icons.refresh, color: AppColor.surfaceColor, size: 16),
                    ),
                  ),
                  Spacing.w(16.w),
                ],
                Expanded(
                  child: MyButton(
                    title: controller.isEditMode.value ? 'Update' : 'Save',
                    onPress: controller.saveDepartment,
                    color: AppColor.successColor,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(
                      controller.isEditMode.value ? Icons.update : Icons.save, 
                      color: AppColor.surfaceColor, 
                      size: 16
                    ),
                  ),
                ),
              ],
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildGradeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Grade',
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(8.h),
        Container(
          width: double.infinity,
          padding: AppPaddings.symmetric(h: 12.w, v: 8.h),
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.primaryLight, width: 1.5),
            borderRadius: AppRadius.all(8.r),
            color: AppColor.surfaceColor,
          ),
          child: DropdownButtonHideUnderline(
            child: Obx(() => DropdownButton<String>(
              value: controller.selectedGrade.value.isEmpty ? null : controller.selectedGrade.value,
              hint: Text(
                'Select Grade',
                style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
              ),
              isExpanded: true,
              items: controller.gradeOptions.map((String grade) {
                return DropdownMenuItem<String>(
                  value: grade,
                  child: Text(
                    grade,
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  controller.selectedGrade.value = newValue;
                }
              },
            )),
          ),
        ),
        Obx(() {
          if (controller.selectedGrade.value.isEmpty) {
            return Padding(
              padding: AppPaddings.only(top: 4.h),
              child: Text(
                'Grade is required',
                style: MyTextTheme.smallBCN.copyWith(color: AppColor.errorColor),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }

  Widget _buildSearchSection() {
    return Container(
      padding: AppPaddings.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: MyTextField(
              controller: controller.searchController,
              labelText: 'Search Departments',
              hintText: 'Search by department name or description',
              prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
            ),
          ),
          Spacing.w(12.w),
          IconButton(
            onPressed: controller.clearSearch,
            icon: Icon(
              Icons.clear,
              color: AppColor.textTertiary,
            ),
            tooltip: 'Clear Search',
          ),
        ],
      ),
    );
  }

  Widget _buildDepartmentList() {
    if (controller.filteredDepartmentList.isEmpty) {
      return _buildEmptyState();
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: AppPaddings.all(16.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.only(topLeft: 12.r, topRight: 12.r),
            ),
            child: Row(
              children: [
                Text(
                  '#',
                  style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                ),
                Spacing.w(16.w),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Department',
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                  ),
                ),
                Spacing.w(16.w),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Grade',
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                  ),
                ),
                Spacing.w(16.w),
                Text(
                  'Action',
                  style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                ),
              ],
            ),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.filteredDepartmentList.length,
            separatorBuilder: (context, index) => Divider(
              color: AppColor.dividerColor,
              height: 1,
            ),
            itemBuilder: (context, index) {
              final department = controller.filteredDepartmentList[index];
              return _buildDepartmentItem(department, index + 1);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDepartmentItem(DepartmentData department, int index) {
    return Container(
      padding: AppPaddings.all(16.w),
      child: Row(
        children: [
          Text(
            '$index',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textSecondary),
          ),
          Spacing.w(16.w),
          Expanded(
            flex: 2,
            child: Text(
              department.depName?.toUpperCase() ?? '',
              style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
            ),
          ),
          Spacing.w(16.w),
          Expanded(
            flex: 2,
            child: Text(
              department.grade ?? '',
              style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
            ),
          ),
          Spacing.w(16.w),
          IconButton(
            onPressed: () {
              controller.editDepartment(department);
            },
            icon: Icon(
              Icons.edit,
              color: AppColor.primaryColor,
              size: 20.sp,
            ),
            tooltip: 'Edit Department',
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(40.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            Icons.business,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16.h),
          Text(
            'No Departments Found',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textTertiary),
          ),
          Spacing.h(8.h),
          Text(
            'Add your first department using the form above',
            style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
