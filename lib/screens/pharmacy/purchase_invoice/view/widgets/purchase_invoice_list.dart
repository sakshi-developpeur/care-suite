import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/purchase_invoice_model.dart';
import 'package:hms/screens/pharmacy/purchase_invoice/controller/purchase_invoice_controller.dart';

class PurchaseInvoiceList extends StatelessWidget {
  final PurchaseInvoiceController controller;

  const PurchaseInvoiceList({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.filteredPurchaseInvoiceList.isEmpty) {
        return _buildEmptyState();
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 600;
          
          if (isMobile) {
            return _buildMobileInvoiceList();
          } else {
            return _buildDesktopInvoiceList();
          }
        },
      );
    });
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(60.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16.r),
        border: Border.all(
          color: AppColor.primaryColor.withOpacity(0.1),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 12.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: AppPaddings.all(24.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(50.r),
            ),
            child: Icon(
              Icons.receipt_long_outlined,
              size: 48.sp,
              color: AppColor.primaryColor,
            ),
          ),
          Spacing.h(24.h),
          Text(
            controller.searchQuery.isNotEmpty
                ? 'No purchase invoices found'
                : 'No purchase invoices available',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 18.sp,
            ),
          ),
          Spacing.h(12.h),
          Text(
            controller.searchQuery.isNotEmpty
                ? 'Try adjusting your search terms or clear the search to see all invoices'
                : 'Create your first purchase invoice using the form above to get started',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildMobileInvoiceList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Container(
          padding: AppPaddings.all(16.w),
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: AppRadius.all(12.r),
            boxShadow: [
              BoxShadow(
                color: AppColor.primaryColor.withOpacity(0.3),
                blurRadius: 8.r,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                Icons.receipt_long,
                color: AppColor.surfaceColor,
                size: 24.sp,
              ),
              Spacing.w(12.w),
              Text(
                'Purchase Invoices',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.surfaceColor,
                  fontSize: 18.sp,
                ),
              ),
              const Spacer(),
              Container(
                padding: AppPaddings.symmetric(h: 12.w, v: 6.h),
                decoration: BoxDecoration(
                  color: AppColor.surfaceColor.withOpacity(0.2),
                  borderRadius: AppRadius.all(20.r),
                ),
                child: Text(
                  '${controller.filteredPurchaseInvoiceList.length}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.surfaceColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        Spacing.h(16.h),
        // Invoice cards
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.filteredPurchaseInvoiceList.length,
          separatorBuilder: (context, index) => Spacing.h(12.h),
          itemBuilder: (context, index) {
            final invoice = controller.filteredPurchaseInvoiceList[index];
            return _buildMobileInvoiceItem(invoice, index + 1);
          },
        ),
      ],
    );
  }

  Widget _buildDesktopInvoiceList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Container(
          padding: AppPaddings.all(20.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColor.primaryColor,
                AppColor.primaryColor.withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: AppRadius.all(12.r),
            boxShadow: [
              BoxShadow(
                color: AppColor.primaryColor.withOpacity(0.3),
                blurRadius: 12.r,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                Icons.receipt_long,
                color: AppColor.surfaceColor,
                size: 28.sp,
              ),
              Spacing.w(16.w),
              Text(
                'Purchase Invoices',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.surfaceColor,
                  fontSize: 20.sp,
                ),
              ),
              const Spacer(),
              Container(
                padding: AppPaddings.symmetric(h: 16.w, v: 8.h),
                decoration: BoxDecoration(
                  color: AppColor.surfaceColor.withOpacity(0.2),
                  borderRadius: AppRadius.all(25.r),
                ),
                child: Text(
                  '${controller.filteredPurchaseInvoiceList.length} invoices',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.surfaceColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        Spacing.h(16.h),
        // Table
        Container(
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
                        'Purchase Date',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Supplier Name',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Purchase No.',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Bill No.',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Net Amount',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Table rows
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.filteredPurchaseInvoiceList.length,
                separatorBuilder: (context, index) => Divider(
                  color: AppColor.dividerColor.withOpacity(0.3),
                  height: 1.h,
                  indent: 16.w,
                  endIndent: 16.w,
                ),
                itemBuilder: (context, index) {
                  final invoice = controller.filteredPurchaseInvoiceList[index];
                  return _buildDesktopInvoiceItem(invoice, index + 1);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileInvoiceItem(PurchaseInvoiceData invoice, int index) {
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
          // Header row with index and net amount
          Row(
            children: [
              Container(
                width: 32.w,
                height: 32.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.primaryColor,
                      AppColor.primaryColor.withOpacity(0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: AppRadius.all(16.r),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.surfaceColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: Text(
                  invoice.purNo ?? '',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 16.sp,
                  ),
                ),
              ),
              Container(
                padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
                decoration: BoxDecoration(
                  color: AppColor.successColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(8.r),
                ),
                child: Text(
                  '₹${(invoice.netAmnt ?? 0).toStringAsFixed(2)}',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.successColor,
                    fontSize: 12.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Spacing.h(16.h),
          // Details grid
          Row(
            children: [
              Expanded(
                child: _buildMobileInvoiceDetail(
                  Icons.calendar_today,
                  'Purchase Date',
                  invoice.purchaseDate ?? '',
                  AppColor.infoColor,
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: _buildMobileInvoiceDetail(
                  Icons.people,
                  'Supplier',
                  invoice.supplierName ?? '',
                  AppColor.successColor,
                ),
              ),
            ],
          ),
          Spacing.h(12.h),
          _buildMobileInvoiceDetail(
            Icons.receipt,
            'Bill No.',
            invoice.billNo ?? '',
            AppColor.warningColor,
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopInvoiceItem(PurchaseInvoiceData invoice, int index) {
    return Container(
      padding: AppPaddings.all(16.w),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              invoice.purchaseDate ?? '',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              invoice.supplierName ?? '',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              invoice.purNo ?? '',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              invoice.billNo ?? '',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '₹${(invoice.netAmnt ?? 0).toStringAsFixed(2)}',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.successColor,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileInvoiceDetail(IconData icon, String label, String value, Color color) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: color,
                size: 16.sp,
              ),
              Spacing.w(6.w),
              Text(
                label,
                style: MyTextTheme.smallBCN.copyWith(
                  color: color,
                  fontSize: 11.sp,
                ),
              ),
            ],
          ),
          Spacing.h(4.h),
          Text(
            value,
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 13.sp,
            ),
          ),
        ],
      ),
    );
  }
}
