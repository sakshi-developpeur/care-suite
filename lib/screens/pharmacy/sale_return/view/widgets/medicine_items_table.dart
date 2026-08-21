import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/sale_return/controller/sale_return_controller.dart';

class MedicineItemsTable extends StatelessWidget {
  final SaleReturnController controller;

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Medicine Items',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 18.sp,
                ),
              ),
              Obx(() => Text(
                'Total Items: ${controller.medicineItems.length}',
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textSecondary,
                  fontSize: 14.sp,
                ),
              )),
            ],
          ),
          Spacing.h(16.h),
          
          Obx(() {
            if (controller.medicineItems.isEmpty) {
              return Container(
                padding: AppPaddings.all(32.w),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: 48.sp,
                        color: AppColor.textSecondary,
                      ),
                      Spacing.h(8.h),
                      Text(
                        'No medicine items added',
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textSecondary,
                          fontSize: 16.sp,
                        ),
                      ),
                      Spacing.h(4.h),
                      Text(
                        'Add medicine items to create a return',
                        style: MyTextTheme.smallBCN.copyWith(
                          color: AppColor.textSecondary,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return LayoutBuilder(
              builder: (context, constraints) {
                bool isMobile = constraints.maxWidth < 600;
                
                if (isMobile) {
                  return _buildMobileView();
                } else {
                  return _buildDesktopView();
                }
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildMobileView() {
    return Column(
      children: controller.medicineItems.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        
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
              _buildMobileRow('Batch', item.batchNo),
              _buildMobileRow('Expiry', item.expiryDate),
              _buildMobileRow('Quantity', item.quantity.toString()),
              _buildMobileRow('Packet/Pcs', item.packetOrPcs),
              _buildMobileRow('Rate', '₹${item.rate.toStringAsFixed(2)}'),
              _buildMobileRow('Amount', '₹${item.amount.toStringAsFixed(2)}'),
              _buildMobileRow('Status', item.returnReason ?? 'N/A'),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMobileRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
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

  Widget _buildDesktopView() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(AppColor.primaryColor.withOpacity(0.1)),
        dataRowMinHeight: 48.h,
        dataRowMaxHeight: 48.h,
        headingTextStyle: MyTextTheme.mediumBCB.copyWith(
          color: AppColor.primaryColor,
          fontSize: 14.sp,
        ),
        dataTextStyle: MyTextTheme.mediumBCN.copyWith(
          color: AppColor.textPrimary,
          fontSize: 13.sp,
        ),
        columns: [
          DataColumn(
            label: Text('Medicine Name'),
          ),
          DataColumn(
            label: Text('Batch No'),
          ),
          DataColumn(
            label: Text('Expiry Date'),
          ),
          DataColumn(
            label: Text('Quantity'),
          ),
          DataColumn(
            label: Text('Packet/Pcs'),
          ),
          DataColumn(
            label: Text('Rate'),
          ),
          DataColumn(
            label: Text('Amount'),
          ),
          DataColumn(
            label: Text('Status'),
          ),
          DataColumn(
            label: Text('Action'),
          ),
        ],
        rows: controller.medicineItems.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          
          return DataRow(
            cells: [
              DataCell(
                Container(
                  constraints: BoxConstraints(maxWidth: 150.w),
                  child: Text(
                    item.medicineName,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              DataCell(Text(item.batchNo)),
              DataCell(Text(item.expiryDate)),
              DataCell(Text(item.quantity.toString())),
              DataCell(Text(item.packetOrPcs)),
              DataCell(Text('₹${item.rate.toStringAsFixed(2)}')),
              DataCell(
                Text(
                  '₹${item.amount.toStringAsFixed(2)}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.successColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              DataCell(
                Container(
                  padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
                  decoration: BoxDecoration(
                    color: AppColor.warningColor.withOpacity(0.1),
                    borderRadius: AppRadius.all(4.r),
                  ),
                  child: Text(
                    item.returnReason ?? 'N/A',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.warningColor,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
              ),
              DataCell(
                GestureDetector(
                  onTap: () => controller.removeMedicineItem(index),
                  child: Container(
                    padding: AppPaddings.all(6.w),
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
