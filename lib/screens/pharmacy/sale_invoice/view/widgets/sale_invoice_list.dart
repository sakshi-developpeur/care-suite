import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/sale_invoice_model.dart';
import 'package:hms/screens/pharmacy/sale_invoice/controller/sale_invoice_controller.dart';

class SaleInvoiceList extends StatelessWidget {
  final SaleInvoiceController controller;

  const SaleInvoiceList({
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
              color: AppColor.mathColor.withOpacity(0.1),
              borderRadius: AppRadius.all(8.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.list_alt,
                  color: AppColor.mathColor,
                  size: 20.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Sale Invoice List',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.mathColor,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ),
          Spacing.h(16.h),
          
          // List
          Obx(() => _buildList()),
        ],
      ),
    );
  }

  Widget _buildList() {
    if (controller.filteredSaleInvoiceList.isEmpty) {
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
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(32.w),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 48.sp,
            color: AppColor.textSecondary,
          ),
          Spacing.h(16.h),
          Text(
            'No sale invoices found',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 16.sp,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Create your first sale invoice to see it here',
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileInvoiceList() {
    return Column(
      children: controller.filteredSaleInvoiceList.map((invoice) {
        return _buildMobileInvoiceCard(invoice);
      }).toList(),
    );
  }

  Widget _buildMobileInvoiceCard(SaleInvoiceData invoice) {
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
                  invoice.saleCode ?? 'N/A',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.primaryColor,
                    fontSize: 14.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
                decoration: BoxDecoration(
                  color: AppColor.successColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(4.r),
                ),
                child: Text(
                  invoice.payMode ?? 'N/A',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.successColor,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ],
          ),
          Spacing.h(8.h),
          _buildMobileInvoiceRow('Date', invoice.saleDate ?? 'N/A'),
          _buildMobileInvoiceRow('Customer', invoice.customerName ?? 'N/A'),
          _buildMobileInvoiceRow('Type', invoice.customerType ?? 'N/A'),
          _buildMobileInvoiceRow('Doctor', invoice.doctorName ?? 'N/A'),
          _buildMobileInvoiceRow('Total', '₹${(invoice.totalAmount ?? 0).toStringAsFixed(2)}'),
          _buildMobileInvoiceRow('Paid', '₹${(invoice.paid ?? 0).toStringAsFixed(2)}'),
          _buildMobileInvoiceRow('Balance', '₹${(invoice.balance ?? 0).toStringAsFixed(2)}'),
        ],
      ),
    );
  }

  Widget _buildMobileInvoiceRow(String label, String value) {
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
          Expanded(
            child: Text(
              value,
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 12.sp,
              ),
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopInvoiceList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(AppColor.primaryColor.withOpacity(0.1)),
        columns: [
          DataColumn(
            label: Text(
              'Sale Code',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Date',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Customer Type',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Customer Name',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Doctor Name',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Total Amount',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Paid',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Balance',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
          DataColumn(
            label: Text(
              'Payment Mode',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
        rows: controller.filteredSaleInvoiceList.map((invoice) {
          return DataRow(
            cells: [
              DataCell(
                Text(
                  invoice.saleCode ?? 'N/A',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  invoice.saleDate ?? 'N/A',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  invoice.customerType ?? 'N/A',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  invoice.customerName ?? 'N/A',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  invoice.doctorName ?? 'N/A',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  '₹${(invoice.totalAmount ?? 0).toStringAsFixed(2)}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.successColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  '₹${(invoice.paid ?? 0).toStringAsFixed(2)}',
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Text(
                  '₹${(invoice.balance ?? 0).toStringAsFixed(2)}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: (invoice.balance ?? 0) > 0 ? AppColor.errorColor : AppColor.successColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
              DataCell(
                Container(
                  padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
                  decoration: BoxDecoration(
                    color: AppColor.successColor.withOpacity(0.1),
                    borderRadius: AppRadius.all(4.r),
                  ),
                  child: Text(
                    invoice.payMode ?? 'N/A',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.successColor,
                      fontSize: 12.sp,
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
