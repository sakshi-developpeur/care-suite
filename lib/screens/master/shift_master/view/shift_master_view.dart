import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/shift_master_model.dart';
import '../controller/shift_master_controller.dart';

class ShiftMasterView extends BasePage<ShiftMasterController> {
  const ShiftMasterView({super.key});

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
            Icons.schedule,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Shift Master',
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
          icon: Icon(
            Icons.refresh,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingView() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildMainContent() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return _buildMobileLayout(controller);
        } else {
          return _buildDesktopLayout(controller);
        }
      },
    );
  }

  Widget _buildMobileLayout(ShiftMasterController controller) {
    return SingleChildScrollView(
      padding: AppPaddings.all(16.w),
      child: Column(
        children: [
          _buildForm(controller),
          Spacing.h(24.h),
          _buildMobileList(controller),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(ShiftMasterController controller) {
    return Padding(
      padding: AppPaddings.all(24.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Form Section
          Expanded(
            flex: 1,
            child: _buildForm(controller),
          ),
          Spacing.w(24.w),
          // List Section
          Expanded(
            flex: 2,
            child: _buildDesktopList(controller),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(ShiftMasterController controller) {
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
            _buildFormHeader(controller),
            Spacing.h(20.h),
            _buildFormFields(controller),
            Spacing.h(24.h),
            _buildActionButtons(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildFormHeader(ShiftMasterController controller) {
    return Row(
      children: [
        Icon(
          Icons.schedule,
          color: AppColor.primaryColor,
          size: 24.sp,
        ),
        Spacing.w(12.w),
        Text(
          'Shift Master',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
      ],
    );
  }

  Widget _buildFormFields(ShiftMasterController controller) {
    return Column(
      children: [
        // Shift Name
        MyTextField(
          controller: controller.shiftNameController,
          labelText: 'Shift Name',
          hintText: 'Enter shift name',
          prefixIcon: Icon(Icons.schedule, color: AppColor.primaryLight, size: 20),
          validator: controller.validateShiftName,
        ),
        Spacing.h(16.h),
        // From Time
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.borderColor),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                print('From time field tapped');
                controller.selectFromTime();
              },
              borderRadius: BorderRadius.circular(8.r),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Row(
                  children: [
                    Icon(Icons.access_time, color: AppColor.primaryLight, size: 20),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Obx(() => Text(
                        controller.fromTimeDisplay.value.isEmpty 
                          ? 'Select from time' 
                          : controller.fromTimeDisplay.value,
                        style: controller.fromTimeDisplay.value.isEmpty
                          ? TextStyle(color: AppColor.textSecondary, fontSize: 16.sp)
                          : TextStyle(color: AppColor.textPrimary, fontSize: 16.sp),
                      )),
                    ),
                    Icon(Icons.access_time, color: AppColor.primaryLight, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
        Spacing.h(16.h),
        // To Time
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.borderColor),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                print('To time field tapped');
                controller.selectToTime();
              },
              borderRadius: BorderRadius.circular(8.r),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Row(
                  children: [
                    Icon(Icons.access_time, color: AppColor.primaryLight, size: 20),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Obx(() => Text(
                        controller.toTimeDisplay.value.isEmpty 
                          ? 'Select to time' 
                          : controller.toTimeDisplay.value,
                        style: controller.toTimeDisplay.value.isEmpty
                          ? TextStyle(color: AppColor.textSecondary, fontSize: 16.sp)
                          : TextStyle(color: AppColor.textPrimary, fontSize: 16.sp),
                      )),
                    ),
                    Icon(Icons.access_time, color: AppColor.primaryLight, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(ShiftMasterController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Obx(() => Column(
            children: [
              if (controller.isEditMode.value) ...[
                SizedBox(
                  width: double.infinity,
                  child: MyButton(
                    title: 'Cancel',
                    onPress: controller.cancelEdit,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.h(12.h),
              ] else ...[
                SizedBox(
                  width: double.infinity,
                  child: MyButton(
                    title: 'Refresh',
                    onPress: controller.refreshData,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.refresh, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.h(12.h),
              ],
              SizedBox(
                width: double.infinity,
                child: MyButton(
                  title: controller.isEditMode.value ? 'Update' : 'Save',
                  onPress: controller.saveShiftMaster,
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
          ));
        } else {
          return Obx(() => Row(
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
                  onPress: controller.saveShiftMaster,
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
          ));
        }
      },
    );
  }

  Widget _buildMobileList(ShiftMasterController controller) {
    return Column(
      children: [
        _buildListHeader(controller),
        Spacing.h(16.h),
        _buildMobileShiftList(controller),
      ],
    );
  }

  Widget _buildDesktopList(ShiftMasterController controller) {
    return Column(
      children: [
        _buildListHeader(controller),
        Spacing.h(16.h),
        _buildDesktopShiftList(controller),
      ],
    );
  }

  Widget _buildListHeader(ShiftMasterController controller) {
    return Container(
      padding: AppPaddings.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.1),
        borderRadius: AppRadius.all(8.r),
        border: Border.all(color: AppColor.primaryColor.withOpacity(0.2)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 600;
          
          if (isMobile) {
            return Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.list_alt,
                      color: AppColor.primaryColor,
                      size: 20.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Shift List',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                    ),
                  ],
                ),
                Spacing.h(12.h),
                MyTextField(
                  controller: controller.searchController,
                  hintText: 'Search shifts...',
                  prefixIcon: Icon(Icons.search, color: AppColor.textTertiary, size: 16),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.clear, color: AppColor.textTertiary, size: 16),
                    onPressed: controller.clearSearch,
                  ),
                ),
              ],
            );
          } else {
            return Row(
              children: [
                Icon(
                  Icons.list_alt,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Shift List',
                  style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                ),
                const Spacer(),
                // Search field with flexible width
                Flexible(
                  child: SizedBox(
                    width: 300.w,
                    child: MyTextField(
                      controller: controller.searchController,
                      hintText: 'Search shifts...',
                      prefixIcon: Icon(Icons.search, color: AppColor.textTertiary, size: 16),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.clear, color: AppColor.textTertiary, size: 16),
                        onPressed: controller.clearSearch,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildMobileShiftList(ShiftMasterController controller) {
    return Obx(() => controller.filteredShiftMasterList.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.filteredShiftMasterList.length,
            itemBuilder: (context, index) {
              final shift = controller.filteredShiftMasterList[index];
              return _buildMobileShiftCard(shift, controller);
            },
          ));
  }

  Widget _buildDesktopShiftList(ShiftMasterController controller) {
    return Obx(() => controller.filteredShiftMasterList.isEmpty
        ? _buildEmptyState()
        : _buildShiftTable(controller));
  }

  Widget _buildMobileShiftCard(ShiftMasterData shift, ShiftMasterController controller) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(color: AppColor.borderColor.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.08),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadius.all(12.r),
          onTap: () => controller.editShift(shift),
          child: Padding(
            padding: AppPaddings.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: AppPaddings.all(8.w),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        borderRadius: AppRadius.all(8.r),
                      ),
                      child: Icon(
                        Icons.schedule,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                    ),
                    Spacing.w(12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            shift.shiftName ?? '',
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Spacing.h(4.h),
                          Text(
                            'Shift Name',
                            style: MyTextTheme.smallBCN.copyWith(
                              color: AppColor.textTertiary,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: AppPaddings.all(6.w),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        borderRadius: AppRadius.all(6.r),
                      ),
                      child: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 16.sp,
                      ),
                    ),
                  ],
                ),
                Spacing.h(12.h),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: AppPaddings.all(12.w),
                        decoration: BoxDecoration(
                          color: AppColor.scaffoldBackground,
                          borderRadius: AppRadius.all(8.r),
                          border: Border.all(color: AppColor.borderColor.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'From',
                              style: MyTextTheme.smallBCN.copyWith(
                                color: AppColor.textTertiary,
                                fontSize: 11.sp,
                              ),
                            ),
                            Spacing.h(4.h),
                            Text(
                              shift.shifTimeStart ?? '',
                              style: MyTextTheme.mediumBCB.copyWith(
                                color: AppColor.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Spacing.w(12.w),
                    Expanded(
                      child: Container(
                        padding: AppPaddings.all(12.w),
                        decoration: BoxDecoration(
                          color: AppColor.scaffoldBackground,
                          borderRadius: AppRadius.all(8.r),
                          border: Border.all(color: AppColor.borderColor.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'To',
                              style: MyTextTheme.smallBCN.copyWith(
                                color: AppColor.textTertiary,
                                fontSize: 11.sp,
                              ),
                            ),
                            Spacing.h(4.h),
                            Text(
                              shift.shiftTimeEnd ?? '',
                              style: MyTextTheme.mediumBCB.copyWith(
                                color: AppColor.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildShiftTable(ShiftMasterController controller) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(color: AppColor.borderColor.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.05),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: MaterialStateProperty.all(AppColor.primaryColor.withOpacity(0.05)),
          headingRowHeight: 56.h,
          dataRowHeight: 64.h,
          horizontalMargin: 16.w,
          columnSpacing: 24.w,
          columns: [
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.edit,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Action',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.schedule,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Shift Name',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.access_time,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'From',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.access_time,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'To',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          rows: controller.filteredShiftMasterList.map((shift) {
            return DataRow(
              cells: [
                DataCell(
                  Container(
                    padding: AppPaddings.all(8.w),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.1),
                      borderRadius: AppRadius.all(8.r),
                    ),
                    child: IconButton(
                      onPressed: () => controller.editShift(shift),
                      icon: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 18.sp,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          shift.shiftName ?? '',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacing.h(4.h),
                        Text(
                          'Shift Name',
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.textTertiary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          shift.shifTimeStart ?? '',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacing.h(4.h),
                        Text(
                          'Start Time',
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.textTertiary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          shift.shiftTimeEnd ?? '',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacing.h(4.h),
                        Text(
                          'End Time',
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.textTertiary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(40.w),
      child: Column(
        children: [
          Container(
            padding: AppPaddings.all(24.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(50.r),
            ),
            child: Icon(
              Icons.schedule_outlined,
              size: 48.sp,
              color: AppColor.primaryColor,
            ),
          ),
          Spacing.h(24.h),
          Text(
            'No Shifts Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add your first shift to get started',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          Spacing.h(24.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(20.r),
              border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.add,
                  color: AppColor.primaryColor,
                  size: 16.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Start by adding a shift above',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
