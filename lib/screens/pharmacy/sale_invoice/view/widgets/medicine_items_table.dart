import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/sale_invoice_model.dart';
import 'package:hms/screens/pharmacy/sale_invoice/controller/sale_invoice_controller.dart';

class MedicineItemsTable extends StatelessWidget {
  final SaleInvoiceController controller;

  const MedicineItemsTable({
    super.key,
    required this.controller,
  });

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
          // Header
          Container(
            padding: AppPaddings.all(12.w),
            decoration: BoxDecoration(
              color: AppColor.warningColor.withOpacity(0.1),
              borderRadius: AppRadius.all(8.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.table_chart,
                  color: AppColor.warningColor,
                  size: 20.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Added Items',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.warningColor,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ),
          Spacing.h(16.h),
          
          // Table
          Obx(() => _buildTable()),
        ],
      ),
    );
  }

  Widget _buildTable() {
    if (controller.medicineItems.isEmpty) {
      return _buildEmptyState();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return _buildMobileTable();
        } else {
          return _buildDesktopTable();
        }
      },
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(32.w),
      child: Column(
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 48.sp,
            color: AppColor.textSecondary,
          ),
          Spacing.h(16.h),
          Text(
            'No items added yet',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 16.sp,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add medicine items to see them here',
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileTable() {
    return Column(
      children: controller.medicineItems.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        return _buildMobileItemCard(index, item);
      }).toList(),
    );
  }

  Widget _buildMobileItemCard(int index, SaleMedicineItem item) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: AppPaddings.all(12.w),
      decoration: BoxDecoration(
        color: AppColor.scaffoldBackground,
        borderRadius: AppRadius.all(8.r),
        border: Border.all(color: AppColor.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  item.medicineName,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              GestureDetector(
                onTap: () => controller.removeMedicineItem(index),
                child: Container(
                  padding: AppPaddings.all(4.w),
                  decoration: BoxDecoration(
                    color: AppColor.errorColor.withOpacity(0.1),
                    borderRadius: AppRadius.all(4.r),
                  ),
                  child: Icon(
                    Icons.delete,
                    color: AppColor.errorColor,
                    size: 16.sp,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(8.h),
          _buildMobileItemRow('Batch No', item.batchNo),
          _buildMobileItemRow('Expiry', item.expiryDate),
          _buildMobileItemRow('Qty', item.quantity.toString()),
          _buildMobileItemRow('Pack/Pcs', item.packetOrPcs),
          _buildMobileItemRow('Rate', '₹${item.rate.toStringAsFixed(2)}'),
          _buildMobileItemRow('Amount', '₹${item.amount.toStringAsFixed(2)}'),
        ],
      ),
    );
  }

  Widget _buildMobileItemRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label:',
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 12.sp,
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
    );
  }

  Widget _buildDesktopTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(AppColor.primaryColor.withOpacity(0.1)),
        columns: [
          DataColumn(
            label: Text(
              'Medicine',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Batch No',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Expiry',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Qty',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Pack/Pcs',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Rate',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Amount',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Action',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
        rows: controller.medicineItems.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return DataRow(
            cells: [
              DataCell(
                Text(
                  item.medicineName,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  item.batchNo,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  item.expiryDate,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  item.quantity.toString(),
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  item.packetOrPcs,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  '₹${item.rate.toStringAsFixed(2)}',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  '₹${item.amount.toStringAsFixed(2)}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.successColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                GestureDetector(
                  onTap: () => controller.removeMedicineItem(index),
                  child: Container(
                    padding: AppPaddings.all(4.w),
                    decoration: BoxDecoration(
                      color: AppColor.errorColor.withOpacity(0.1),
                      borderRadius: AppRadius.all(4.r),
                    ),
                    child: Icon(
                      Icons.delete,
                      color: AppColor.errorColor,
                      size: 16.sp,
                    ),
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
