import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/test_type_master_model.dart';
import '../controller/test_type_master_controller.dart';

class TestTypeMasterView extends BasePage<TestTypeMasterController> {
  const TestTypeMasterView({super.key});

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
            Icons.science,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Test Type Master',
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
          _buildMobileTestTypeList(controller),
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
                _buildTestTypeTable(controller),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(TestTypeMasterController controller) {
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
                    'Test Type Information',
                    style: MyTextTheme.largeBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacing.h(20.h),
                  
                  // Test Type Name
                  MyTextField(
                    controller: controller.testTypeController,
                    labelText: 'Test Type',
                    hintText: 'Enter test type name',
                    prefixIcon: Icon(Icons.science, color: AppColor.primaryLight, size: 20),
                    validator: controller.validateTestType,
                  ),
                  Spacing.h(16.h),
                  
                  // Description
                  MyTextField(
                    controller: controller.descriptionController,
                    labelText: 'Description',
                    hintText: 'Enter description',
                    prefixIcon: Icon(Icons.description, color: AppColor.primaryLight, size: 20),
                    validator: controller.validateDescription,
                  ),
                  Spacing.h(16.h),
                  
                  // Status Dropdown
                  Obx(() => DropdownButtonFormField<String>(
                    value: controller.selectedStatus.value,
                    decoration: InputDecoration(
                      labelText: 'Status',
                      hintText: 'Select status',
                      prefixIcon: Icon(Icons.check_circle_outline, color: AppColor.primaryLight, size: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    items: ['Active', 'Inactive'].map((status) {
                      return DropdownMenuItem<String>(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        controller.selectedStatus.value = value;
                      }
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select a status';
                      }
                      return null;
                    },
                  )),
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
                                    ? 'Select entry date' 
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

  Widget _buildActionButtons(TestTypeMasterController controller) {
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
                  onPress: controller.saveTestTypeMaster,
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
                  onPress: controller.saveTestTypeMaster,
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

  Widget _buildListHeader(TestTypeMasterController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Test Type List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.h(12.h),
              MyTextField(
                controller: controller.searchController,
                hintText: 'Search by Test Type or Description',
                prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                onChanged: (value) => controller.searchTestTypeMaster(value),
              ),
            ],
          );
        } else {
          return Row(
            children: [
              Text(
                'Test Type List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.w(16.w),
              Expanded(
                child: MyTextField(
                  controller: controller.searchController,
                  hintText: 'Search by Test Type or Description',
                  prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                  onChanged: (value) => controller.searchTestTypeMaster(value),
                ),
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildMobileTestTypeList(TestTypeMasterController controller) {
    return Obx(() {
      if (controller.filteredTestTypeMasterList.isEmpty) {
        return _buildEmptyState();
      }
      
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.filteredTestTypeMasterList.length,
        itemBuilder: (context, index) {
          final testType = controller.filteredTestTypeMasterList[index];
          return _buildMobileTestTypeCard(testType, controller);
        },
      );
    });
  }

  Widget _buildMobileTestTypeCard(TestTypeMasterData testType, TestTypeMasterController controller) {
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
                    'Test Type: ${testType.typeName ?? 'N/A'}',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => controller.editTestTypeMaster(testType),
                  icon: Icon(
                    Icons.edit,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  tooltip: 'Edit Test Type',
                ),
              ],
            ),
            Spacing.h(8.h),
            Text(
              'Description: ${testType.description ?? 'N/A'}',
              style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
            ),
            Spacing.h(4.h),
            Text(
              'Status: ${testType.active == true ? 'Active' : 'Inactive'}',
              style: MyTextTheme.smallBCB.copyWith(
                color: testType.active == true ? AppColor.successColor : AppColor.errorColor,
              ),
            ),
            if (testType.entryDate != null) ...[
              Spacing.h(4.h),
              Text(
                'Entry Date: ${testType.entryDate}',
                style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTestTypeTable(TestTypeMasterController controller) {
    return Obx(() {
      if (controller.filteredTestTypeMasterList.isEmpty) {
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
                    Icon(Icons.science, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Test Type', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.description, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Description', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.check_circle, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Status', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Entry Date', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
            rows: controller.filteredTestTypeMasterList.map((testType) {
              return DataRow(
                cells: [
                  DataCell(
                    IconButton(
                      onPressed: () => controller.editTestTypeMaster(testType),
                      icon: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                      tooltip: 'Edit Test Type',
                    ),
                  ),
                  DataCell(
                    Text(
                      testType.typeName ?? 'N/A',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                  DataCell(
                    Text(
                      testType.description ?? 'N/A',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                  DataCell(
                    Text(
                      testType.active == true ? 'Active' : 'Inactive',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: testType.active == true ? AppColor.successColor : AppColor.errorColor,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      testType.entryDate ?? 'N/A',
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
            Icons.science_outlined,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16.h),
          Text(
            'No Test Types Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add a new test type to get started',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }
}
