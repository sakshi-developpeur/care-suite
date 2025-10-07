import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/purchase_invoice_model.dart';
import 'package:hms/screens/pharmacy/purchase_invoice/controller/purchase_invoice_controller.dart';

class MedicineItemsTable extends StatelessWidget {
  final PurchaseInvoiceController controller;

  const MedicineItemsTable({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.medicineItems.isEmpty) {
        return _buildEmptyState();
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 600;
          
          if (isMobile) {
            return _buildMobileMedicineList();
          } else {
            return _buildDesktopMedicineTable();
          }
        },
      );
    });
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(40.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(
          color: AppColor.primaryColor.withOpacity(0.1),
          width: 2,
        ),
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
          Icon(
            Icons.medication_outlined,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16.h),
          Text(
            'No medicine items added',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textSecondary,
              fontSize: 16.sp,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add medicine items using the form above',
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.textTertiary,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildMobileMedicineList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Container(
          padding: AppPaddings.all(16.w),
          decoration: BoxDecoration(
            color: AppColor.warningColor,
            borderRadius: AppRadius.all(12.r),
            boxShadow: [
              BoxShadow(
                color: AppColor.warningColor.withOpacity(0.3),
                blurRadius: 8.r,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                Icons.medication,
                color: AppColor.surfaceColor,
                size: 24.sp,
              ),
              Spacing.w(12.w),
              Text(
                'Medicine Items',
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
                  '${controller.medicineItems.length}',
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
        // Medicine cards
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.medicineItems.length,
          separatorBuilder: (context, index) => Spacing.h(12.h),
          itemBuilder: (context, index) {
            final item = controller.medicineItems[index];
            return _buildMobileMedicineItem(item, index);
          },
        ),
      ],
    );
  }

  Widget _buildDesktopMedicineTable() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Container(
          padding: AppPaddings.all(20.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColor.warningColor,
                AppColor.warningColor.withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: AppRadius.all(12.r),
            boxShadow: [
              BoxShadow(
                color: AppColor.warningColor.withOpacity(0.3),
                blurRadius: 12.r,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                Icons.medication,
                color: AppColor.surfaceColor,
                size: 28.sp,
              ),
              Spacing.w(16.w),
              Text(
                'Medicine Items',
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
                  '₹{controller.medicineItems.length} items',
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
                padding: AppPaddings.all(12.w),
                decoration: BoxDecoration(
                  color: AppColor.warningColor.withOpacity(0.05),
                  borderRadius: AppRadius.only(topLeft: 12.r, topRight: 12.r),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Medicine Name',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.warningColor,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Batch No',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.warningColor,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Expiry Date',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.warningColor,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Qty',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.warningColor,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Rate',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.warningColor,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'MRP',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.warningColor,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Amount',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.warningColor,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Net Amount',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.warningColor,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Action',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.warningColor,
                          fontSize: 12.sp,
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
                itemCount: controller.medicineItems.length,
                separatorBuilder: (context, index) => Divider(
                  color: AppColor.dividerColor.withOpacity(0.3),
                  height: 1.h,
                  indent: 16.w,
                  endIndent: 16.w,
                ),
                itemBuilder: (context, index) {
                  final item = controller.medicineItems[index];
                  return _buildDesktopMedicineItem(item, index);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileMedicineItem(MedicineItem item, int index) {
    return Container(
      padding: AppPaddings.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(
          color: AppColor.warningColor.withOpacity(0.1),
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
          // Header row with name and delete button
          Row(
            children: [
              Container(
                width: 32.w,
                height: 32.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.warningColor,
                      AppColor.warningColor.withOpacity(0.7),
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
                  item.medicineName,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 16.sp,
                  ),
                ),
              ),
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColor.errorColor,
                  borderRadius: AppRadius.all(8.r),
                ),
                child: IconButton(
                  onPressed: () => controller.removeMedicineItem(index),
                  icon: Icon(
                    Icons.delete,
                    color: AppColor.surfaceColor,
                    size: 18.sp,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                ),
              ),
            ],
          ),
          Spacing.h(16.h),
          // Details grid
          Row(
            children: [
              Expanded(
                child: _buildMobileMedicineDetail(
                  Icons.qr_code,
                  'Batch',
                  item.batchNo,
                  AppColor.infoColor,
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: _buildMobileMedicineDetail(
                  Icons.calendar_today,
                  'Expiry',
                  item.expiryDate,
                  AppColor.successColor,
                ),
              ),
            ],
          ),
          Spacing.h(12.h),
          Row(
            children: [
              Expanded(
                child: _buildMobileMedicineDetail(
                  Icons.numbers,
                  'Qty',
                  '${item.quantity}',
                  AppColor.primaryColor,
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: _buildMobileMedicineDetail(
                  Icons.currency_rupee,
                  'Rate',
                  '₹${item.rate?.toStringAsFixed(2) ?? '0.00'}',
                  AppColor.warningColor,
                ),
              ),
            ],
          ),
          Spacing.h(12.h),
          Row(
            children: [
              Expanded(
                child: _buildMobileMedicineDetail(
                  Icons.currency_rupee,
                  'MRP',
                  '₹${item.mrp?.toStringAsFixed(2) ?? '0.00'}',
                  AppColor.successColor,
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: _buildMobileMedicineDetail(
                  Icons.currency_rupee,
                  'Amount',
                  '₹${item.amount?.toStringAsFixed(2) ?? '0.00'}',
                  AppColor.primaryColor,
                ),
              ),
            ],
          ),
          Spacing.h(12.h),
          _buildMobileMedicineDetail(
            Icons.calculate,
            'Net Amount',
            '₹${item.netAmount?.toStringAsFixed(2) ?? '0.00'}',
            AppColor.successColor,
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopMedicineItem(MedicineItem item, int index) {
    return Container(
      padding: AppPaddings.all(12.w),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              item.medicineName,
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 12.sp,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Text(
              item.batchNo,
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 12.sp,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Text(
              item.expiryDate,
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 12.sp,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Text(
              '₹{item.quantity}',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              '₹₹{item.rate.toStringAsFixed(2)}',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              '₹₹{item.mrp.toStringAsFixed(2)}',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              '₹₹{item.amount.toStringAsFixed(2)}',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Text(
              '₹${item.netAmount?.toStringAsFixed(2) ?? '0.00'}',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.successColor,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Container(
              padding: AppPaddings.symmetric(h: 2.w, v: 1.h),
              child: Container(
                width: 32.w,
                height: 32.h,
                decoration: BoxDecoration(
                  color: AppColor.errorColor,
                  borderRadius: AppRadius.all(6.r),
                ),
                child: IconButton(
                  onPressed: () => controller.removeMedicineItem(index),
                  icon: Icon(
                    Icons.delete,
                    color: AppColor.surfaceColor,
                    size: 16.sp,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileMedicineDetail(IconData icon, String label, String value, Color color) {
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
