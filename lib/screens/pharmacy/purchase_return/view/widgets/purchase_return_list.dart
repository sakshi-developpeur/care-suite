import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/purchase_return_model.dart';
import 'package:hms/screens/pharmacy/purchase_return/controller/purchase_return_controller.dart';

class PurchaseReturnList extends StatelessWidget {
  final PurchaseReturnController controller;
  const PurchaseReturnList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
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
          _buildSectionHeader(),
          Spacing.h(16.h),
          _buildSearchSection(),
          Spacing.h(16.h),
          _buildPurchaseReturnList(),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Container(
      padding: AppPaddings.all(12.w),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.1),
        borderRadius: AppRadius.all(8.r),
        border: Border.all(
          color: AppColor.primaryColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.list_alt,
            color: AppColor.primaryColor,
            size: 20.sp,
          ),
          Spacing.w(8.w),
          Text(
            'Purchase Return History',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.primaryColor,
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Row(
      children: [
        Expanded(
          child: MyTextField(
            controller: controller.searchController,
            hintText: 'Search by Purchase Return No., Supplier, or Date...',
            prefixIcon: Icon(Icons.search, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: controller.searchController.text.isNotEmpty
                ? IconButton(
                    onPressed: controller.clearSearch,
                    icon: Icon(Icons.clear, color: AppColor.textSecondary, size: 20.sp),
                  )
                : null,
          ),
        ),
        Spacing.w(12.w),
        Container(
          padding: AppPaddings.all(8.w),
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: AppRadius.all(8.r),
          ),
          child: Icon(
            Icons.filter_list,
            color: AppColor.surfaceColor,
            size: 20.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildPurchaseReturnList() {
    return Obx(() {
      if (controller.filteredPurchaseReturnList.isEmpty) {
        return _buildEmptyState();
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 600;
          if (isMobile) {
            return _buildMobilePurchaseReturnList();
          } else {
            return _buildDesktopPurchaseReturnList();
          }
        },
      );
    });
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(32.w),
      child: Column(
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 64.sp,
            color: AppColor.textSecondary,
          ),
          Spacing.h(16.h),
          Text(
            'No Purchase Returns Found',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 18.sp,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Start by creating your first purchase return',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
          if (controller.searchController.text.isNotEmpty) ...[
            Spacing.h(16.h),
            ElevatedButton(
              onPressed: controller.clearSearch,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
                foregroundColor: AppColor.surfaceColor,
              ),
              child: Text('Clear Search'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMobilePurchaseReturnList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.filteredPurchaseReturnList.length,
      separatorBuilder: (context, index) => Spacing.h(12.h),
      itemBuilder: (context, index) {
        final purchaseReturn = controller.filteredPurchaseReturnList[index];
        return _buildMobilePurchaseReturnItem(purchaseReturn, index);
      },
    );
  }

  Widget _buildMobilePurchaseReturnItem(PurchaseReturnData purchaseReturn, int index) {
    return Container(
      padding: AppPaddings.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(
          color: AppColor.primaryColor.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.05),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.primaryColor,
                      AppColor.primaryColor.withOpacity(0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: AppRadius.all(20.r),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.surfaceColor,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      purchaseReturn.purNo ?? '',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontSize: 16.sp,
                      ),
                    ),
                    Text(
                      purchaseReturn.supplierName ?? 'Unknown Supplier',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
                decoration: BoxDecoration(
                  color: AppColor.successColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(12.r),
                ),
                child: Text(
                  purchaseReturn.payMode ?? 'Cash',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.successColor,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(16.h),
          
          // Details
          Row(
            children: [
              Expanded(
                child: _buildMobileDetail(
                  Icons.calendar_today,
                  'Date',
                  purchaseReturn.purchaseDate ?? '',
                  AppColor.infoColor,
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: _buildMobileDetail(
                  Icons.receipt,
                  'Bill No.',
                  purchaseReturn.billNo ?? 'N/A',
                  AppColor.warningColor,
                ),
              ),
            ],
          ),
          Spacing.h(12.h),
          
          Row(
            children: [
              Expanded(
                child: _buildMobileDetail(
                  Icons.currency_rupee,
                  'Total Amount',
                  '₹${purchaseReturn.totalAmount?.toStringAsFixed(2) ?? '0.00'}',
                  AppColor.primaryColor,
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: _buildMobileDetail(
                  Icons.calculate,
                  'Net Amount',
                  '₹${purchaseReturn.netAmnt?.toStringAsFixed(2) ?? '0.00'}',
                  AppColor.successColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileDetail(IconData icon, String label, String value, Color color) {
    return Container(
      padding: AppPaddings.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: AppRadius.all(8.r),
        border: Border.all(
          color: color.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: color,
            size: 16.sp,
          ),
          Spacing.w(8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                    fontSize: 10.sp,
                  ),
                ),
                Text(
                  value,
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopPurchaseReturnList() {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.05),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Table header
          Container(
            padding: AppPaddings.all(16.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.05),
              borderRadius: AppRadius.only(topLeft: 12.r, topRight: 12.r),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'Purchase Return No.',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    'Supplier',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Date',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Bill No.',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Total Amount',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Net Amount',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Payment Mode',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          // Table rows
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.filteredPurchaseReturnList.length,
            separatorBuilder: (context, index) => Divider(
              height: 1.h,
              color: AppColor.borderColor,
            ),
            itemBuilder: (context, index) {
              final purchaseReturn = controller.filteredPurchaseReturnList[index];
              return _buildDesktopPurchaseReturnItem(purchaseReturn, index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopPurchaseReturnItem(PurchaseReturnData purchaseReturn, int index) {
    return Container(
      padding: AppPaddings.all(16.w),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              purchaseReturn.purNo ?? '',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Text(
              purchaseReturn.supplierName ?? 'Unknown',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Text(
              purchaseReturn.purchaseDate ?? '',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              purchaseReturn.billNo ?? 'N/A',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              '₹${purchaseReturn.totalAmount?.toStringAsFixed(2) ?? '0.00'}',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              '₹${purchaseReturn.netAmnt?.toStringAsFixed(2) ?? '0.00'}',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.successColor,
                fontSize: 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Container(
              padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
              decoration: BoxDecoration(
                color: AppColor.successColor.withOpacity(0.1),
                borderRadius: AppRadius.all(12.r),
              ),
              child: Text(
                purchaseReturn.payMode ?? 'Cash',
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.successColor,
                  fontSize: 12.sp,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
