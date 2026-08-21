import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/diagnosis_master_model.dart';
import '../controller/diagnosis_master_controller.dart';

class DiagnosisMasterView extends BasePage<DiagnosisMasterController> {
  const DiagnosisMasterView({super.key});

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
            Icons.medical_information,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Diagnosis Master',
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
          _buildMobileDiagnosisList(controller),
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
                _buildDiagnosisTable(controller),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(DiagnosisMasterController controller) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Diagnosis Information',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.h(20.h),
              
              // Diagnosis Name
              MyTextField(
                controller: controller.diagnosisController,
                labelText: 'Diagnosis Name',
                hintText: 'Enter diagnosis name',
                prefixIcon: Icon(Icons.medical_information, color: AppColor.primaryLight, size: 20),
                validator: controller.validateDiagnosis,
              ),
              Spacing.h(16.h),
              
              // Management/Operation
              MyTextField(
                controller: controller.managementOperationController,
                labelText: 'Management/Op.',
                hintText: 'Enter management/operation',
                prefixIcon: Icon(Icons.medical_services, color: AppColor.primaryLight, size: 20),
                validator: controller.validateManagementOperation,
              ),
              Spacing.h(16.h),
              
              // Advice
              MyTextField(
                controller: controller.adviceController,
                labelText: 'Advice',
                hintText: 'Enter advice',
                prefixIcon: Icon(Icons.lightbulb_outline, color: AppColor.primaryLight, size: 20),
                validator: controller.validateAdvice,
              ),
              Spacing.h(24.h),
              
              // Action Buttons
              _buildActionButtons(controller),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(DiagnosisMasterController controller) {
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
                  onPress: controller.saveDiagnosisMaster,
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
                  onPress: controller.saveDiagnosisMaster,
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

  Widget _buildListHeader(DiagnosisMasterController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Diagnosis List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.h(12.h),
              MyTextField(
                controller: controller.searchController,
                hintText: 'Search diagnosis...',
                prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                onChanged: (value) => controller.searchDiagnosisMaster(value),
              ),
            ],
          );
        } else {
          return Row(
            children: [
              Text(
                'Diagnosis List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.w(16.w),
                Expanded(
                  child: MyTextField(
                    controller: controller.searchController,
                    hintText: 'Search diagnosis...',
                    prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                    onChanged: (value) => controller.searchDiagnosisMaster(value),
                  ),
                ),
            ],
          );
        }
      },
    );
  }

  Widget _buildMobileDiagnosisList(DiagnosisMasterController controller) {
    return Obx(() {
      if (controller.filteredDiagnosisMasterList.isEmpty) {
        return _buildEmptyState();
      }
      
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.filteredDiagnosisMasterList.length,
        itemBuilder: (context, index) {
          final diagnosis = controller.filteredDiagnosisMasterList[index];
          return _buildMobileDiagnosisCard(diagnosis, controller);
        },
      );
    });
  }

  Widget _buildMobileDiagnosisCard(DiagnosisMasterData diagnosis, DiagnosisMasterController controller) {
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
                    diagnosis.diagnosis ?? 'N/A',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => controller.editDiagnosisMaster(diagnosis),
                  icon: Icon(
                    Icons.edit,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  tooltip: 'Edit Diagnosis',
                ),
              ],
            ),
            Spacing.h(8.h),
            Text(
              'Management: ${diagnosis.managementOperation ?? 'N/A'}',
              style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
            ),
            Spacing.h(4.h),
            Text(
              'Advice: ${diagnosis.advice ?? 'N/A'}',
              style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiagnosisTable(DiagnosisMasterController controller) {
    return Obx(() {
      if (controller.filteredDiagnosisMasterList.isEmpty) {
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
                    Icon(Icons.medical_information, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Diagnosis Name', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.medical_services, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Management/Op.', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.lightbulb_outline, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Advice', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
            rows: controller.filteredDiagnosisMasterList.map((diagnosis) {
              return DataRow(
                cells: [
                  DataCell(
                    IconButton(
                      onPressed: () => controller.editDiagnosisMaster(diagnosis),
                      icon: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                      tooltip: 'Edit Diagnosis',
                    ),
                  ),
                  DataCell(
                    Text(
                      diagnosis.diagnosis ?? 'N/A',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                  DataCell(
                    Text(
                      diagnosis.managementOperation ?? 'N/A',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                  DataCell(
                    Text(
                      diagnosis.advice ?? 'N/A',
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
            Icons.medical_information_outlined,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16.h),
          Text(
            'No Diagnosis Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add a new diagnosis to get started',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }
}
