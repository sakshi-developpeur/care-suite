import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/discount_master_model.dart';
import '../controller/discount_master_controller.dart';

class DiscountMasterView extends BasePage<DiscountMasterController> {
  const DiscountMasterView({super.key});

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
            Icons.money_off,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Discount Master',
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
          _buildMobileDiscountList(controller),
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
                _buildDiscountTable(controller),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(DiscountMasterController controller) {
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
                'Discount Information',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.h(20.h),
              
              // User Selection
              Obx(() => ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: constraints.maxWidth,
                ),
                child: DropdownButtonFormField<int>(
                  value: controller.selectedUserId.value == 0 ? null : controller.selectedUserId.value,
                  decoration: InputDecoration(
                    labelText: 'User',
                    hintText: 'Select user',
                    prefixIcon: Icon(Icons.person, color: AppColor.primaryLight, size: 20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  isExpanded: true,
                  items: controller.userList.map((user) {
                    return DropdownMenuItem<int>(
                      value: user.userId,
                      child: Text(
                        '${user.name} (${user.userName})',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    controller.selectedUserId.value = value ?? 0;
                  },
                  validator: (value) => controller.validateUser(value?.toString()),
                ),
              )),
              Spacing.h(16.h),
              
              // Discount Percentage
              MyTextField(
                controller: controller.discountPercentageController,
                labelText: 'Discount Percentage',
                hintText: 'Enter discount percentage (0-100)',
                prefixIcon: Icon(Icons.percent, color: AppColor.primaryLight, size: 20),
                keyboardType: TextInputType.number,
                validator: controller.validateDiscountPercentage,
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

  Widget _buildActionButtons(DiscountMasterController controller) {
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
                  onPress: controller.saveDiscountMaster,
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
                  onPress: controller.saveDiscountMaster,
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

  Widget _buildListHeader(DiscountMasterController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Discount List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.h(12.h),
              MyTextField(
                controller: controller.searchController,
                hintText: 'Search discount...',
                prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                onChanged: (value) => controller.searchDiscountMaster(value),
              ),
            ],
          );
        } else {
          return Row(
            children: [
              Text(
                'Discount List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.w(16.w),
              Expanded(
                child: MyTextField(
                  controller: controller.searchController,
                  hintText: 'Search discount...',
                  prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
                  onChanged: (value) => controller.searchDiscountMaster(value),
                ),
              ),
            ],
          );
        }
      },
    );
  }

  Widget _buildMobileDiscountList(DiscountMasterController controller) {
    return Obx(() {
      if (controller.filteredDiscountMasterList.isEmpty) {
        return _buildEmptyState();
      }
      
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.filteredDiscountMasterList.length,
        itemBuilder: (context, index) {
          final discount = controller.filteredDiscountMasterList[index];
          return _buildMobileDiscountCard(discount, controller);
        },
      );
    });
  }

  Widget _buildMobileDiscountCard(DiscountMasterData discount, DiscountMasterController controller) {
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
                    '${discount.discountPercentage?.toString() ?? 'N/A'}%',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => controller.editDiscountMaster(discount),
                  icon: Icon(
                    Icons.edit,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  tooltip: 'Edit Discount',
                ),
              ],
            ),
            Spacing.h(8.h),
            Text(
              'User: ${controller.getUserNameById(discount.userId ?? 0)}',
              style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
            ),
            Spacing.h(4.h),
            Text(
              'Role: ${discount.roles ?? 'N/A'}',
              style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscountTable(DiscountMasterController controller) {
    return Obx(() {
      if (controller.filteredDiscountMasterList.isEmpty) {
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
                    Text('Discount %', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.person, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('User', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              DataColumn(
                label: Row(
                  children: [
                    Icon(Icons.security, color: AppColor.primaryColor, size: 16.sp),
                    Spacing.w(4.w),
                    Text('Role', style: MyTextTheme.mediumBCB.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
            rows: controller.filteredDiscountMasterList.map((discount) {
              return DataRow(
                cells: [
                  DataCell(
                    IconButton(
                      onPressed: () => controller.editDiscountMaster(discount),
                      icon: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                      tooltip: 'Edit Discount',
                    ),
                  ),
                  DataCell(
                    Text(
                      '${discount.discountPercentage?.toString() ?? 'N/A'}%',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                  DataCell(
                    Text(
                      controller.getUserNameById(discount.userId ?? 0),
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                  ),
                  DataCell(
                    Text(
                      discount.roles ?? 'N/A',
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
            Icons.money_off_outlined,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16.h),
          Text(
            'No Discount Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textTertiary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add a new discount to get started',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }
}
