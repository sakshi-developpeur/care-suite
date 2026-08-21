import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/sale_return/controller/sale_return_controller.dart';

class SaleReturnList extends StatelessWidget {
  final SaleReturnController controller;

  const SaleReturnList({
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
          Text(
            'Sale Return History',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 18.sp,
            ),
          ),
          Spacing.h(16.h),
          
          Obx(() {
            if (controller.filteredSaleReturnList.isEmpty) {
              return Container(
                padding: AppPaddings.all(32.w),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.receipt_long_outlined,
                        size: 48.sp,
                        color: AppColor.textSecondary,
                      ),
                      Spacing.h(8.h),
                      Text(
                        'No sale returns found',
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textSecondary,
                          fontSize: 16.sp,
                        ),
                      ),
                      Spacing.h(4.h),
                      Text(
                        'Sale returns will appear here once created',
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
      children: controller.filteredSaleReturnList.map((returnData) {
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
                      returnData.saleCode ?? 'N/A',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                  Container(
                    padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
                    decoration: BoxDecoration(
                      color: AppColor.successColor.withOpacity(0.1),
                      borderRadius: AppRadius.all(4.r),
                    ),
                    child: Text(
                      'Return #${returnData.saleReturnNo ?? 0}',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.successColor,
                        fontSize: 10.sp,
                      ),
                    ),
                  ),
                ],
              ),
              Spacing.h(8.h),
              _buildMobileRow('Date', returnData.saleDate ?? 'N/A'),
              _buildMobileRow('Customer', returnData.customerName ?? 'N/A'),
              _buildMobileRow('Type', returnData.customerType ?? 'N/A'),
              _buildMobileRow('Doctor', returnData.doctorName ?? 'N/A'),
              _buildMobileRow('Total Amount', '₹${returnData.totalAmount?.toStringAsFixed(2) ?? '0.00'}'),
              _buildMobileRow('Discount', '₹${returnData.discount?.toStringAsFixed(2) ?? '0.00'}'),
              _buildMobileRow('CGST', '₹${returnData.cgst?.toStringAsFixed(2) ?? '0.00'}'),
              _buildMobileRow('SGST', '₹${returnData.sgst?.toStringAsFixed(2) ?? '0.00'}'),
              _buildMobileRow('IGST', '₹${returnData.igst?.toStringAsFixed(2) ?? '0.00'}'),
              _buildMobileRow('Payment Mode', returnData.payMode ?? 'N/A'),
              _buildMobileRow('Paid', '₹${returnData.paid?.toStringAsFixed(2) ?? '0.00'}'),
              _buildMobileRow('Balance', '₹${returnData.balance?.toStringAsFixed(2) ?? '0.00'}'),
              if (returnData.remark?.isNotEmpty == true)
                _buildMobileRow('Remark', returnData.remark!),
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
          Expanded(
            child: Text(
              value,
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.right,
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
            label: Text('Return #'),
          ),
          DataColumn(
            label: Text('Sale Code'),
          ),
          DataColumn(
            label: Text('Date'),
          ),
          DataColumn(
            label: Text('Customer Type'),
          ),
          DataColumn(
            label: Text('Customer Name'),
          ),
          DataColumn(
            label: Text('Doctor Name'),
          ),
          DataColumn(
            label: Text('Total Amount'),
          ),
          DataColumn(
            label: Text('Discount'),
          ),
          DataColumn(
            label: Text('CGST'),
          ),
          DataColumn(
            label: Text('SGST'),
          ),
          DataColumn(
            label: Text('IGST'),
          ),
          DataColumn(
            label: Text('Payment Mode'),
          ),
          DataColumn(
            label: Text('Paid'),
          ),
          DataColumn(
            label: Text('Balance'),
          ),
        ],
        rows: controller.filteredSaleReturnList.map((returnData) {
          return DataRow(
            cells: [
              DataCell(
                Container(
                  padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
                  decoration: BoxDecoration(
                    color: AppColor.successColor.withOpacity(0.1),
                    borderRadius: AppRadius.all(4.r),
                  ),
                  child: Text(
                    '${returnData.saleReturnNo ?? 0}',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.successColor,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
              ),
              DataCell(
                Container(
                  constraints: BoxConstraints(maxWidth: 120.w),
                  child: Text(
                    returnData.saleCode ?? 'N/A',
                    overflow: TextOverflow.ellipsis,
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                    ),
                  ),
                ),
              ),
              DataCell(Text(returnData.saleDate ?? 'N/A')),
              DataCell(Text(returnData.customerType ?? 'N/A')),
              DataCell(
                Container(
                  constraints: BoxConstraints(maxWidth: 120.w),
                  child: Text(
                    returnData.customerName ?? 'N/A',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              DataCell(
                Container(
                  constraints: BoxConstraints(maxWidth: 120.w),
                  child: Text(
                    returnData.doctorName ?? 'N/A',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              DataCell(
                Text(
                  '₹${returnData.totalAmount?.toStringAsFixed(2) ?? '0.00'}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.successColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              DataCell(Text('₹${returnData.discount?.toStringAsFixed(2) ?? '0.00'}')),
              DataCell(Text('₹${returnData.cgst?.toStringAsFixed(2) ?? '0.00'}')),
              DataCell(Text('₹${returnData.sgst?.toStringAsFixed(2) ?? '0.00'}')),
              DataCell(Text('₹${returnData.igst?.toStringAsFixed(2) ?? '0.00'}')),
              DataCell(
                Container(
                  padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
                  decoration: BoxDecoration(
                    color: AppColor.infoColor.withOpacity(0.1),
                    borderRadius: AppRadius.all(4.r),
                  ),
                  child: Text(
                    returnData.payMode ?? 'N/A',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.infoColor,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
              ),
              DataCell(Text('₹${returnData.paid?.toStringAsFixed(2) ?? '0.00'}')),
              DataCell(
                Text(
                  '₹${returnData.balance?.toStringAsFixed(2) ?? '0.00'}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: returnData.balance != null && returnData.balance! > 0 
                        ? AppColor.errorColor 
                        : AppColor.successColor,
                    fontWeight: FontWeight.bold,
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
