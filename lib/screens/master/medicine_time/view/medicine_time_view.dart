import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/medicine_time_model.dart';
import 'package:lottie/lottie.dart';
import '../controller/medicine_time_controller.dart';
import '../../../../app_manager/utils/constant.dart';

class MedicineTimeView extends BasePage<MedicineTimeController> {
  const MedicineTimeView({super.key});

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
            Icons.medical_services,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Medicine Time Master',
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
          
          // Medicine Time List
          _buildMedicineTimeList(),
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
            Text(
              'Add Medicine Time',
              style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
            ),
            Spacing.h(20.h),
            
            // Medicine Time Input
            MyTextField(
              controller: controller.medicineTimeController,
              labelText: 'Medicine Time',
              hintText: 'e.g., Morning, Night',
              validator: controller.validateMedicineTime,
              prefixIcon: Icon(Icons.access_time, color: AppColor.primaryLight, size: 20),
            ),
            Spacing.h(16.h),
            
            // Description Input
            MyTextField(
              controller: controller.descriptionController,
              labelText: 'Description',
              hintText: 'Short description',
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
                    onPress: controller.saveMedicineTime,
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
              labelText: 'Search Medicine Times',
              hintText: 'Search by medicine time or description',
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

  Widget _buildMedicineTimeList() {
    if (controller.filteredMedicineTimeList.isEmpty) {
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
                    'Medicine Time',
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                  ),
                ),
                Spacing.w(16.w),
                Expanded(
                  flex: 3,
                  child: Text(
                    'Description',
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
            itemCount: controller.filteredMedicineTimeList.length,
            separatorBuilder: (context, index) => Divider(
              color: AppColor.dividerColor,
              height: 1,
            ),
            itemBuilder: (context, index) {
              final medicineTime = controller.filteredMedicineTimeList[index];
              return _buildMedicineTimeItem(medicineTime, index + 1);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMedicineTimeItem(MedicineTimeData medicineTime, int index) {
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
              medicineTime.medicineTime?.toUpperCase() ?? '',
              style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
            ),
          ),
          Spacing.w(16.w),
          Expanded(
            flex: 3,
            child: Text(
              medicineTime.description ?? '',
              style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
            ),
          ),
          Spacing.w(16.w),
          IconButton(
            onPressed: () => controller.editMedicineTime(medicineTime),
            icon: Icon(
              Icons.edit,
              color: AppColor.primaryColor,
              size: 20.sp,
            ),
            tooltip: 'Edit Medicine Time',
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
            Icons.access_time,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16.h),
          Text(
            'No Medicine Times Found',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textTertiary),
          ),
          Spacing.h(8.h),
          Text(
            'Add your first medicine time using the form above',
            style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
