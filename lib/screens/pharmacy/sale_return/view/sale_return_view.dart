import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/sale_return/controller/sale_return_controller.dart';
import 'package:lottie/lottie.dart';
import '../../../../app_manager/utils/constant.dart';
import 'widgets/sale_return_details_form.dart';
import 'widgets/medicine_details_form.dart';
import 'widgets/medicine_items_table.dart';
import 'widgets/amount_summary.dart';
import 'widgets/sale_return_list.dart';

class SaleReturnView extends BasePage<SaleReturnController> {
  const SaleReturnView({super.key});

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
      title: Text(
        'Sale Return',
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
          // Sale Return Details Form
          SaleReturnDetailsForm(controller: controller),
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
          
          // Action Buttons
          _buildActionButtons(),
          Spacing.h(24.h),
          
          // Search Section
          _buildSearchSection(),
          Spacing.h(16.h),
          
          // Sale Return List
          SaleReturnList(controller: controller),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: MyElevatedButton(
                  text: 'Submit Return',
                  onPressed: controller.saveSaleReturnData,
                  backgroundColor: AppColor.primaryColor,
                  textColor: AppColor.surfaceColor,
                  icon: Icon(Icons.save, color: AppColor.surfaceColor, size: 20.sp),
                ),
              ),
            ],
          );
        } else {
          return Row(
            children: [
              Expanded(
                child: MyElevatedButton(
                  text: 'Submit Return',
                  onPressed: controller.saveSaleReturnData,
                  backgroundColor: AppColor.primaryColor,
                  textColor: AppColor.surfaceColor,
                  icon: Icon(Icons.save, color: AppColor.surfaceColor, size: 20.sp),
                ),
              ),
            ],
          );
        }
      },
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search Sale Returns',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 16.sp,
            ),
          ),
          Spacing.h(12.h),
          MyTextField(
            controller: controller.searchController,
            hintText: 'Search by sale code, customer name, customer type, doctor name, or payment mode...',
            prefixIcon: Icon(Icons.search, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: Obx(() => controller.searchQuery.value.isNotEmpty
                ? IconButton(
                    onPressed: controller.clearSearch,
                    icon: Icon(Icons.clear, color: AppColor.textSecondary, size: 20.sp),
                  )
                : const SizedBox.shrink()),
          ),
          Obx(() {
            if (controller.searchQuery.value.isNotEmpty) {
              return Column(
                children: [
                  Spacing.h(8.h),
                  Text(
                    '${controller.filteredSaleReturnList.length} returns found',
                    style: MyTextTheme.smallBCN.copyWith(
                      color: AppColor.textSecondary,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
