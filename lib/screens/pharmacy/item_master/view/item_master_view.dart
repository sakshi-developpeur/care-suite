import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/app_manager/utils/constant.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:lottie/lottie.dart';
import '../controller/item_master_controller.dart';
import 'widgets/item_master_form.dart';
import 'widgets/item_master_list.dart';

class ItemMasterView extends BasePage<ItemMasterController> {
  const ItemMasterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      appBar: _buildAppBar(),
      body: Obx(() => controller.isLoading
          ? _buildLoadingView()
          : _buildMainContent(context)),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text(
        'Item Master',
        style: MyTextTheme.largeBCB.copyWith(color: AppColor.surfaceColor),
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            Constant.loading,
            width: 200.w,
            height: 200.h,
          ),
          Spacing.h(16),
          Text(
            'Loading items...',
            style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.refreshData,
      color: AppColor.primaryColor,
      backgroundColor: AppColor.surfaceColor,
      child: SingleChildScrollView(
        padding: AppPaddings.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFormSection(context),
            Spacing.h(24),
            _buildSaveButton(),
            Spacing.h(24),
            _buildItemMasterListSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildFormSection(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        if (isMobile) {
          return ItemMasterForm(controller: controller);
        } else {
          return ItemMasterForm(controller: controller);
        }
      },
    );
  }

  Widget _buildItemMasterListSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Item Master List',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontSize: 20.sp,
          ),
        ),
        Spacing.h(16.h),
        ItemMasterList(controller: controller),
      ],
    );
  }

  Widget _buildSaveButton() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Obx(() => Column(
            children: [
              if (controller.isEditMode.value) ...[
                SizedBox(
                  width: double.infinity,
                  child: MyElevatedButton(
                    text: 'Cancel',
                    onPressed: controller.cancelEdit,
                    backgroundColor: AppColor.textSecondary,
                    textColor: AppColor.surfaceColor,
                    icon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 20.sp),
                  ),
                ),
                Spacing.h(12.h),
              ],
              SizedBox(
                width: double.infinity,
                child: MyElevatedButton(
                  text: controller.isEditMode.value ? 'Update Item' : 'Save Item',
                  onPressed: controller.saveItemMaster,
                  backgroundColor: AppColor.successColor,
                  textColor: AppColor.surfaceColor,
                  icon: Icon(
                    controller.isEditMode.value ? Icons.update : Icons.save, 
                    color: AppColor.surfaceColor, 
                    size: 20.sp
                  ),
                ),
              ),
            ],
          ));
        } else {
          return Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (controller.isEditMode.value) ...[
                MyElevatedButton(
                  text: 'Cancel',
                  onPressed: controller.cancelEdit,
                  backgroundColor: AppColor.textSecondary,
                  textColor: AppColor.surfaceColor,
                  icon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 20.sp),
                ),
                Spacing.w(16.w),
              ],
              MyElevatedButton(
                text: controller.isEditMode.value ? 'Update Item' : 'Save Item',
                onPressed: controller.saveItemMaster,
                backgroundColor: AppColor.successColor,
                textColor: AppColor.surfaceColor,
                icon: Icon(
                  controller.isEditMode.value ? Icons.update : Icons.save, 
                  color: AppColor.surfaceColor, 
                  size: 20.sp
                ),
              ),
            ],
          ));
        }
      },
    );
  }
}
