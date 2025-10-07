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
import '../controller/purchase_return_controller.dart';
import 'widgets/purchase_details_form.dart';
import 'widgets/medicine_details_form.dart';
import 'widgets/medicine_items_table.dart';
import 'widgets/amount_summary.dart';
import 'widgets/purchase_return_list.dart';

class PurchaseReturnView extends BasePage<PurchaseReturnController> {
  const PurchaseReturnView({super.key});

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
        'Purchase Return',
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
          Spacing.h(24.h),
          Text(
            'Loading Purchase Return Data...',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return SingleChildScrollView(
      padding: AppPaddings.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Purchase Details Form
          PurchaseDetailsForm(controller: controller),
          Spacing.h(24.h),
          
          // Medicine Details Form
          MedicineDetailsForm(controller: controller),
          Spacing.h(24.h),
          
          // Medicine Items Table
          MedicineItemsTable(controller: controller),
          Spacing.h(24.h),
          
          // Amount Summary
          AmountSummary(controller: controller),
          Spacing.h(24.h),
          
          // Save Button
          _buildSaveButton(),
          Spacing.h(24.h),
          
          // Purchase Return List
          PurchaseReturnList(controller: controller),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return Center(
      child: MyElevatedButton(
        text: 'Save Purchase Return',
        onPressed: controller.savePurchaseReturn,
        backgroundColor: AppColor.successColor,
        textColor: AppColor.surfaceColor,
        icon: Icon(Icons.save, color: AppColor.surfaceColor, size: 20.sp),
      ),
    );
  }
}
