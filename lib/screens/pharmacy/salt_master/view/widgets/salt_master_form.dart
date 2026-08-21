import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/screens/pharmacy/salt_master/controller/salt_master_controller.dart';

class SaltMasterForm extends StatelessWidget {
  const SaltMasterForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SaltMasterController>();

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(12.r),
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
          // Header
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.science,
                  color: AppColor.primaryColor,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Add New Salt',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 20.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Form Fields
          LayoutBuilder(
            builder: (context, constraints) {
              bool isMobile = constraints.maxWidth < 600;
              
              if (isMobile) {
                return _buildMobileForm(controller);
              } else {
                return _buildDesktopForm(controller);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMobileForm(SaltMasterController controller) {
    return Column(
      children: [
        // Salt Name
        MyTextField(
          controller: controller.saltNameController,
          headerText: 'Salt Name',
          hintText: 'Enter salt name',
          prefixIcon: Icon(
            Icons.science,
            color: AppColor.primaryColor,
            size: 20.sp,
          ),
        ),
        SizedBox(height: 20.h),
        
        // Buttons
        Obx(() => Row(
          children: [
            if (controller.isEditMode.value) ...[
              Expanded(
                child: MyButton(
                  title: 'Cancel',
                  onPress: controller.cancelEdit,
                  color: AppColor.textSecondary,
                  textColor: AppColor.surfaceColor,
                ),
              ),
              SizedBox(width: 12.w),
            ] else ...[
              Expanded(
                child: MyButton(
                  title: 'Refresh',
                  onPress: controller.refreshData,
                  color: AppColor.textSecondary,
                  textColor: AppColor.surfaceColor,
                ),
              ),
              SizedBox(width: 12.w),
            ],
            Expanded(
              child: Obx(() => MyButton(
                title: controller.isSaving.value 
                  ? 'Saving...' 
                  : (controller.isEditMode.value ? 'Update' : 'Save'),
                onPress: controller.isSaving.value ? null : controller.saveSaltMaster,
                color: AppColor.successColor,
                textColor: AppColor.surfaceColor,
              )),
            ),
          ],
        )),
      ],
    );
  }

  Widget _buildDesktopForm(SaltMasterController controller) {
    return Column(
      children: [
        // Salt Name
        MyTextField(
          controller: controller.saltNameController,
          headerText: 'Salt Name',
          hintText: 'Enter salt name',
          prefixIcon: Icon(
            Icons.science,
            color: AppColor.primaryColor,
            size: 20.sp,
          ),
        ),
        SizedBox(height: 20.h),
        
        // Buttons
        Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (controller.isEditMode.value) ...[
              MyButton(
                title: 'Cancel',
                onPress: controller.cancelEdit,
                color: AppColor.textSecondary,
                textColor: AppColor.surfaceColor,
              ),
              SizedBox(width: 12.w),
            ] else ...[
              MyButton(
                title: 'Refresh',
                onPress: controller.refreshData,
                color: AppColor.textSecondary,
                textColor: AppColor.surfaceColor,
              ),
              SizedBox(width: 12.w),
            ],
            Obx(() => MyButton(
              title: controller.isSaving.value 
                ? 'Saving...' 
                : (controller.isEditMode.value ? 'Update' : 'Save'),
              onPress: controller.isSaving.value ? null : controller.saveSaltMaster,
              color: AppColor.successColor,
              textColor: AppColor.surfaceColor,
            )),
          ],
        )),
      ],
    );
  }
}
