import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/purchase_invoice/controller/purchase_invoice_controller.dart';

class AmountSummary extends StatelessWidget {
  final PurchaseInvoiceController controller;

  const AmountSummary({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return _buildMobileAmountSummary();
        } else {
          return _buildDesktopAmountSummary();
        }
      },
    );
  }

  Widget _buildMobileAmountSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Container(
          padding: AppPaddings.all(16.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColor.infoColor,
                AppColor.infoColor.withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: AppRadius.all(12.r),
            boxShadow: [
              BoxShadow(
                color: AppColor.infoColor.withOpacity(0.3),
                blurRadius: 8.r,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                Icons.calculate,
                color: AppColor.surfaceColor,
                size: 24.sp,
              ),
              Spacing.w(12.w),
              Text(
                'Amount Summary',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.surfaceColor,
                  fontSize: 18.sp,
                ),
              ),
            ],
          ),
        ),
        Spacing.h(16.h),
        
        // Summary cards
        Container(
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
            children: [
              // Subtotal
              Obx(() {
                final subtotal = controller.medicineItems.fold(0.0, (sum, item) => sum + (item.amount ?? 0.0));
                return _buildMobileSummaryRow(
                  'Subtotal',
                  '₹${subtotal.toStringAsFixed(2)}',
                  Icons.currency_rupee,
                  AppColor.primaryColor,
                );
              }),
              Spacing.h(12.h),
              
              // Item Discounts
              Obx(() {
                final totalItemDiscounts = controller.medicineItems.fold(0.0, (sum, item) => sum + (item.itemDiscountAmount ?? 0.0));
                if (totalItemDiscounts > 0) {
                  return Column(
                    children: [
                      _buildMobileSummaryRow(
                        'Item Discounts',
                        '-₹${totalItemDiscounts.toStringAsFixed(2)}',
                        Icons.discount,
                        AppColor.warningColor,
                      ),
                      Spacing.h(12.h),
                    ],
                  );
                }
                return const SizedBox.shrink();
              }),
              
              // Taxable Amount
              Obx(() {
                final subtotal = controller.medicineItems.fold(0.0, (sum, item) => sum + (item.amount ?? 0.0));
                final totalItemDiscounts = controller.medicineItems.fold(0.0, (sum, item) => sum + (item.itemDiscountAmount ?? 0.0));
                final taxableAmount = subtotal - totalItemDiscounts;
                return _buildMobileSummaryRow(
                  'Taxable Amount',
                  '₹${taxableAmount.toStringAsFixed(2)}',
                  Icons.calculate,
                  AppColor.infoColor,
                );
              }),
              Spacing.h(12.h),
              
              // CGST
              Obx(() {
                if (controller.cgst.value > 0) {
                  return Column(
                    children: [
                      _buildMobileSummaryRow(
                        'CGST',
                        '₹${controller.cgst.value.toStringAsFixed(2)}',
                        Icons.receipt,
                        AppColor.successColor,
                      ),
                      Spacing.h(12.h),
                    ],
                  );
                }
                return const SizedBox.shrink();
              }),
              
              // SGST
              Obx(() {
                if (controller.sgst.value > 0) {
                  return Column(
                    children: [
                      _buildMobileSummaryRow(
                        'SGST',
                        '₹${controller.sgst.value.toStringAsFixed(2)}',
                        Icons.receipt,
                        AppColor.successColor,
                      ),
                      Spacing.h(12.h),
                    ],
                  );
                }
                return const SizedBox.shrink();
              }),
              
              // IGST
              Obx(() {
                if (controller.igst.value > 0) {
                  return Column(
                    children: [
                      _buildMobileSummaryRow(
                        'IGST',
                        '₹${controller.igst.value.toStringAsFixed(2)}',
                        Icons.receipt,
                        AppColor.warningColor,
                      ),
                      Spacing.h(12.h),
                    ],
                  );
                }
                return const SizedBox.shrink();
              }),
              
              // Discount Amount
              _buildMobileInputRow(
                'Discount Amount',
                controller.discountAmountController,
                Icons.discount,
                AppColor.infoColor,
                () => controller.calculateTotalAmounts(),
              ),
              Spacing.h(12.h),
              
              // Balance
              _buildMobileInputRow(
                'Balance',
                controller.balanceController,
                Icons.account_balance_wallet,
                AppColor.warningColor,
                () => controller.calculateTotalAmounts(), // Trigger calculation when balance changes
              ),
              Spacing.h(12.h),
              
              // Net Amount
              Obx(() => _buildMobileSummaryRow(
                'Net Amount (after GST & Discount)',
                '₹${controller.netAmount.value.toStringAsFixed(2)}',
                Icons.calculate,
                AppColor.successColor,
              )),
              Spacing.h(12.h),
              
              // Payment Mode
              _buildMobilePaymentModeDropdown(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopAmountSummary() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left side - empty space
        Expanded(
          flex: 2,
          child: Container(),
        ),
        Spacing.w(16.w),
        
        // Right side - Amount Summary
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: AppPaddings.all(20.w),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.infoColor,
                      AppColor.infoColor.withOpacity(0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: AppRadius.all(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.infoColor.withOpacity(0.3),
                      blurRadius: 12.r,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.calculate,
                      color: AppColor.surfaceColor,
                      size: 28.sp,
                    ),
                    Spacing.w(16.w),
                    Text(
                      'Amount Summary',
                      style: MyTextTheme.largeBCB.copyWith(
                        color: AppColor.surfaceColor,
                        fontSize: 20.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Spacing.h(16.h),
              
              // Summary container
              Container(
                padding: AppPaddings.all(20.w),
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
                    // Subtotal
                    Obx(() {
                      final subtotal = controller.medicineItems.fold(0.0, (sum, item) => sum + (item.amount ?? 0.0));
                      return _buildDesktopSummaryRow(
                        'Subtotal',
                        '₹${subtotal.toStringAsFixed(2)}',
                        Icons.currency_rupee,
                        AppColor.primaryColor,
                      );
                    }),
                    Spacing.h(16.h),
                    
                    // Item Discounts
                    Obx(() {
                      final totalItemDiscounts = controller.medicineItems.fold(0.0, (sum, item) => sum + (item.itemDiscountAmount ?? 0.0));
                      if (totalItemDiscounts > 0) {
                        return Column(
                          children: [
                            _buildDesktopSummaryRow(
                              'Item Discounts',
                              '-₹${totalItemDiscounts.toStringAsFixed(2)}',
                              Icons.discount,
                              AppColor.warningColor,
                            ),
                            Spacing.h(16.h),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    }),
                    
                    // Taxable Amount
                    Obx(() {
                      final subtotal = controller.medicineItems.fold(0.0, (sum, item) => sum + (item.amount ?? 0.0));
                      final totalItemDiscounts = controller.medicineItems.fold(0.0, (sum, item) => sum + (item.itemDiscountAmount ?? 0.0));
                      final taxableAmount = subtotal - totalItemDiscounts;
                      return _buildDesktopSummaryRow(
                        'Taxable Amount',
                        '₹${taxableAmount.toStringAsFixed(2)}',
                        Icons.calculate,
                        AppColor.infoColor,
                      );
                    }),
                    Spacing.h(16.h),
                    
                    // CGST
                    Obx(() {
                      if (controller.cgst.value > 0) {
                        return Column(
                          children: [
                            _buildDesktopSummaryRow(
                              'CGST',
                              '₹${controller.cgst.value.toStringAsFixed(2)}',
                              Icons.receipt,
                              AppColor.successColor,
                            ),
                            Spacing.h(16.h),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    }),
                    
                    // SGST
                    Obx(() {
                      if (controller.sgst.value > 0) {
                        return Column(
                          children: [
                            _buildDesktopSummaryRow(
                              'SGST',
                              '₹${controller.sgst.value.toStringAsFixed(2)}',
                              Icons.receipt,
                              AppColor.successColor,
                            ),
                            Spacing.h(16.h),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    }),
                    
                    // IGST
                    Obx(() {
                      if (controller.igst.value > 0) {
                        return Column(
                          children: [
                            _buildDesktopSummaryRow(
                              'IGST',
                              '₹${controller.igst.value.toStringAsFixed(2)}',
                              Icons.receipt,
                              AppColor.warningColor,
                            ),
                            Spacing.h(16.h),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    }),
                    
                    // Discount Amount
                    _buildDesktopInputRow(
                      'Discount Amount',
                      controller.discountAmountController,
                      Icons.discount,
                      AppColor.infoColor,
                      () => controller.calculateTotalAmounts(),
                    ),
                    Spacing.h(16.h),
                    
                    // Balance
                    _buildDesktopInputRow(
                      'Balance',
                      controller.balanceController,
                      Icons.account_balance_wallet,
                      AppColor.warningColor,
                      () => controller.calculateTotalAmounts(), // Trigger calculation when balance changes
                    ),
                    Spacing.h(16.h),
                    
                    // Net Amount
                    Obx(() => _buildDesktopSummaryRow(
                      'Net Amount (after GST & Discount)',
                      '₹${controller.netAmount.value.toStringAsFixed(2)}',
                      Icons.calculate,
                      AppColor.successColor,
                    )),
                    Spacing.h(16.h),
                    
                    // Payment Mode
                    _buildDesktopPaymentModeDropdown(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileSummaryRow(String label, String value, IconData icon, Color color) {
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
            size: 20.sp,
          ),
          Spacing.w(12.w),
          Expanded(
            child: Text(
              label,
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: MyTextTheme.mediumBCB.copyWith(
                color: color,
                fontSize: 14.sp,
              ),
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopSummaryRow(String label, String value, IconData icon, Color color) {
    return Row(
      children: [
        Icon(
          icon,
          color: color,
          size: 20.sp,
        ),
        Spacing.w(12.w),
        Expanded(
          child: Text(
            label,
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
          ),
        ),
        Text(
          value,
          style: MyTextTheme.mediumBCB.copyWith(
            color: color,
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildMobileInputRow(String label, TextEditingController controller, IconData icon, Color color, VoidCallback onChanged) {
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
                size: 20.sp,
              ),
              Spacing.w(8.w),
              Text(
                label,
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          Spacing.h(8.h),
          MyTextField(
            controller: controller,
            hintText: '0',
            onChanged: (_) => onChanged(),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopInputRow(String label, TextEditingController controller, IconData icon, Color color, VoidCallback onChanged) {
    return Row(
      children: [
        Icon(
          icon,
          color: color,
          size: 20.sp,
        ),
        Spacing.w(12.w),
        Expanded(
          child: Text(
            label,
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
          ),
        ),
        SizedBox(
          width: 100.w,
          child: MyTextField(
            controller: controller,
            hintText: '0',
            onChanged: (_) => onChanged(),
          ),
        ),
      ],
    );
  }

  Widget _buildMobilePaymentModeDropdown() {
    return Container(
      padding: AppPaddings.all(12.w),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.05),
        borderRadius: AppRadius.all(8.r),
        border: Border.all(
          color: AppColor.primaryColor.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.payment,
                color: AppColor.primaryColor,
                size: 20.sp,
              ),
              Spacing.w(8.w),
              Text(
                'Payment Mode',
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          Spacing.h(8.h),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.borderColor),
              borderRadius: AppRadius.all(8.r),
            ),
            child: Obx(() => DropdownButtonFormField<String>(
              value: controller.selectedPaymentMode.value.isEmpty ? null : controller.selectedPaymentMode.value,
              decoration: InputDecoration(
                hintText: 'Select Payment Mode',
                hintStyle: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textSecondary,
                  fontSize: 14.sp,
                ),
                border: InputBorder.none,
                contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
              ),
              items: controller.paymentModes.map((String mode) {
                return DropdownMenuItem<String>(
                  value: mode,
                  child: Text(
                    mode,
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) => controller.selectedPaymentMode.value = value ?? '',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
              isExpanded: true,
              menuMaxHeight: 300.h,
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopPaymentModeDropdown() {
    return Row(
      children: [
        Icon(
          Icons.payment,
          color: AppColor.primaryColor,
          size: 20.sp,
        ),
        Spacing.w(12.w),
        Expanded(
          child: Text(
            'Payment Mode',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
          ),
        ),
        SizedBox(
          width: 120.w,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.borderColor),
              borderRadius: AppRadius.all(8.r),
            ),
            child: Obx(() => DropdownButtonFormField<String>(
              value: controller.selectedPaymentMode.value.isEmpty ? null : controller.selectedPaymentMode.value,
              decoration: InputDecoration(
                hintText: 'Select Mode',
                hintStyle: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textSecondary,
                  fontSize: 14.sp,
                ),
                border: InputBorder.none,
                contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
              ),
              items: controller.paymentModes.map((String mode) {
                return DropdownMenuItem<String>(
                  value: mode,
                  child: Text(
                    mode,
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) => controller.selectedPaymentMode.value = value ?? '',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
              isExpanded: true,
              menuMaxHeight: 300.h,
            )),
          ),
        ),
      ],
    );
  }
}
