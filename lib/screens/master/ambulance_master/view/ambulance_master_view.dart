import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/ambulance_master_model.dart';
import '../controller/ambulance_master_controller.dart';

class AmbulanceMasterView extends BasePage<AmbulanceMasterController> {
  const AmbulanceMasterView({super.key});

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
            Icons.local_hospital,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Ambulance Master',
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
          return _buildMobileLayout();
        } else {
          return _buildDesktopLayout();
        }
      },
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildForm(controller),
          Spacing.h(24.h),
          _buildListHeader(controller),
          Spacing.h(16.h),
          _buildMobileAmbulanceList(controller),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Padding(
      padding: EdgeInsets.all(24.w),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildListHeader(controller),
                Spacing.h(16.h),
                _buildAmbulanceTable(controller),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(AmbulanceMasterController controller) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Form(
          key: controller.formKey,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ambulance Information',
                    style: MyTextTheme.largeBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacing.h(20.h),
                  
                  // Driver Selection
                  Obx(() => DropdownButtonFormField<int>(
                    value: controller.selectedDriverId.value == 0 ? null : controller.selectedDriverId.value,
                    decoration: InputDecoration(
                      labelText: 'Driver',
                      hintText: 'Select driver',
                      prefixIcon: Icon(Icons.person, color: AppColor.primaryLight, size: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    isExpanded: true,
                    items: controller.driverList.map((driver) {
                      return DropdownMenuItem<int>(
                        value: driver.empCode,
                        child: Text(
                          '${driver.empName ?? 'N/A'} (${driver.empCode})',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      controller.selectedDriverId.value = value ?? 0;
                      controller.selectedDriverName.value = controller.driverList
                          .firstWhereOrNull((driver) => driver.empCode == value)?.empName ?? '';
                    },
                    validator: (value) => controller.validateDriver(value?.toString()),
                  )),
                  Spacing.h(16.h),
                  
                  // Ambulance Number
                  MyTextField(
                    controller: controller.ambulanceNumberController,
                    labelText: 'Ambulance Number',
                    hintText: 'Enter ambulance number',
                    prefixIcon: Icon(Icons.local_hospital, color: AppColor.primaryLight, size: 20),
                    validator: controller.validateAmbulanceNumber,
                  ),
                  Spacing.h(16.h),
                  
                  // Date Selection
                  GestureDetector(
                    onTap: controller.selectDate,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColor.borderColor),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_today, color: AppColor.primaryLight, size: 20),
                            Spacing.w(12.w),
                            Expanded(
                              child: Obx(() => Text(
                                controller.selectedDate.value.isEmpty 
                                    ? 'Select date' 
                                    : controller.selectedDate.value,
                                style: controller.selectedDate.value.isEmpty
                                    ? TextStyle(color: AppColor.textSecondary, fontSize: 16.sp)
                                    : TextStyle(color: AppColor.textPrimary, fontSize: 16.sp),
                              )),
                            ),
                            Icon(Icons.calendar_today, color: AppColor.primaryLight, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Spacing.h(24.h),
                  
                  // Action Buttons
                  _buildActionButtons(controller),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(AmbulanceMasterController controller) {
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
                  onPress: controller.saveAmbulanceMaster,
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
                  onPress: controller.saveAmbulanceMaster,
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

  Widget _buildListHeader(AmbulanceMasterController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ambulance List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.h(12.h),
              MyTextField(
                controller: controller.searchController,
                hintText: 'Search by Ambulance Number or Driver',
                prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                onChanged: (value) => controller.searchAmbulanceMaster(value),
              ),
            ],
          );
        } else {
          return Row(
            children: [
              Text(
                'Ambulance List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.w(16.w),
              Expanded(
                child: MyTextField(
                  controller: controller.searchController,
                  hintText: 'Search by Ambulance Number or Driver',
                  prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                  onChanged: (value) => controller.searchAmbulanceMaster(value),
                ),
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildMobileAmbulanceList(AmbulanceMasterController controller) {
    return Obx(() {
      if (controller.filteredAmbulanceMasterList.isEmpty) {
        return _buildEmptyState();
      }
      
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.filteredAmbulanceMasterList.length,
        itemBuilder: (context, index) {
          final ambulance = controller.filteredAmbulanceMasterList[index];
          return _buildMobileAmbulanceCard(ambulance, controller);
        },
      );
    });
  }

  Widget _buildMobileAmbulanceCard(AmbulanceMasterData ambulance, AmbulanceMasterController controller) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Ambulance: ${ambulance.ambulanceNumber ?? 'N/A'}',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => controller.editAmbulanceMaster(ambulance),
                  icon: Icon(
                    Icons.edit,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  tooltip: 'Edit Ambulance',
                ),
              ],
            ),
            Spacing.h(8.h),
            Text(
              'Driver: ${ambulance.empName ?? 'N/A'}',
              style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
            ),
            Spacing.h(4.h),
            Text(
              'Date: ${ambulance.createDate ?? 'N/A'}',
              style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmbulanceTable(AmbulanceMasterController controller) {
    return Obx(() {
      if (controller.filteredAmbulanceMasterList.isEmpty) {
        return _buildEmptyState();
      }
      
      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: [
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.edit, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Action', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.local_hospital, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Ambulance', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.person, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Driver', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Date', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
            rows: controller.filteredAmbulanceMasterList.map((ambulance) {
              return DataRow(
                cells: [
                  DataCell(
                    IconButton(
                      onPressed: () => controller.editAmbulanceMaster(ambulance),
                      icon: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                      tooltip: 'Edit Ambulance',
                    ),
                  ),
                  DataCell(
                    Text(
                      ambulance.ambulanceNumber ?? 'N/A',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                  DataCell(
                    Text(
                      ambulance.empName ?? 'N/A',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                  DataCell(
                    Text(
                      ambulance.createDate ?? 'N/A',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      );
    });
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.local_hospital_outlined,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16.h),
          Text(
            'No Ambulance Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add a new ambulance to get started',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }
}
