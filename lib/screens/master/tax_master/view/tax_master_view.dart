import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/tax_master_model.dart';
import '../controller/tax_master_controller.dart';

class TaxMasterView extends BasePage<TaxMasterController> {
  const TaxMasterView({super.key});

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
            Icons.account_balance,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Tax Master',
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
          _buildMobileTaxList(controller),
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
                _buildTaxTable(controller),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(TaxMasterController controller) {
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
                    'Tax Information',
                    style: MyTextTheme.largeBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacing.h(20.h),
                  
                  // Tax Percentage
                  MyTextField(
                    controller: controller.taxController,
                    labelText: 'Tax Percentage',
                    hintText: 'Enter tax percentage (0-100)',
                    prefixIcon: Icon(Icons.percent, color: AppColor.primaryLight, size: 20),
                    keyboardType: TextInputType.number,
                    validator: controller.validateTax,
                  ),
                  Spacing.h(16.h),
                  
                  // Status Selection
                  Obx(() => DropdownButtonFormField<String>(
                    value: controller.selectedStatus.value,
                    decoration: InputDecoration(
                      labelText: 'Status',
                      hintText: 'Select status',
                      prefixIcon: Icon(Icons.toggle_on, color: AppColor.primaryLight, size: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    isExpanded: true,
                    items: controller.statusOptions.map((status) {
                      return DropdownMenuItem<String>(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                    onChanged: (value) {
                      controller.selectedStatus.value = value ?? 'Active';
                    },
                    validator: controller.validateStatus,
                  )),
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

  Widget _buildActionButtons(TaxMasterController controller) {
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
                  onPress: controller.saveTaxMaster,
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
                  onPress: controller.saveTaxMaster,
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

  Widget _buildListHeader(TaxMasterController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tax List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.h(12.h),
              MyTextField(
                controller: controller.searchController,
                hintText: 'Search tax...',
                prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                onChanged: (value) => controller.searchTaxMaster(value),
              ),
            ],
          );
        } else {
          return Row(
            children: [
              Text(
                'Tax List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.w(16.w),
              Expanded(
                child: MyTextField(
                  controller: controller.searchController,
                  hintText: 'Search tax...',
                  prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                  onChanged: (value) => controller.searchTaxMaster(value),
                ),
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildMobileTaxList(TaxMasterController controller) {
    return Obx(() {
      if (controller.filteredTaxMasterList.isEmpty) {
        return _buildEmptyState();
      }
      
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.filteredTaxMasterList.length,
        itemBuilder: (context, index) {
          final tax = controller.filteredTaxMasterList[index];
          return _buildMobileTaxCard(tax, controller);
        },
      );
    });
  }

  Widget _buildMobileTaxCard(TaxMasterData tax, TaxMasterController controller) {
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
                    '${tax.tax?.toString() ?? 'N/A'}%',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => controller.editTaxMaster(tax),
                  icon: Icon(
                    Icons.edit,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  tooltip: 'Edit Tax',
                ),
              ],
            ),
            Spacing.h(8.h),
            Row(
              children: [
                Icon(
                  tax.status == 'Active' ? Icons.check_circle : Icons.cancel,
                  color: tax.status == 'Active' ? AppColor.successColor : AppColor.errorColor,
                  size: 16.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Status: ${tax.status ?? 'N/A'}',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: tax.status == 'Active' ? AppColor.successColor : AppColor.errorColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaxTable(TaxMasterController controller) {
    return Obx(() {
      if (controller.filteredTaxMasterList.isEmpty) {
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
                    Icon(Icons.percent, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Tax %', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.toggle_on, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Status', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
            rows: controller.filteredTaxMasterList.map((tax) {
              return DataRow(
                cells: [
                  DataCell(
                    IconButton(
                      onPressed: () => controller.editTaxMaster(tax),
                      icon: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                      tooltip: 'Edit Tax',
                    ),
                  ),
                  DataCell(
                    Text(
                      '${tax.tax?.toString() ?? 'N/A'}%',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                  DataCell(
                    Row(
                      children: [
                        Icon(
                          tax.status == 'Active' ? Icons.check_circle : Icons.cancel,
                          color: tax.status == 'Active' ? AppColor.successColor : AppColor.errorColor,
                          size: 16.sp,
                        ),
                        Spacing.w(8.w),
                        Text(
                          tax.status ?? 'N/A',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: tax.status == 'Active' ? AppColor.successColor : AppColor.errorColor,
                          ),
                        ),
                      ],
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
            Icons.account_balance_outlined,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16.h),
          Text(
            'No Tax Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add a new tax to get started',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }
}
