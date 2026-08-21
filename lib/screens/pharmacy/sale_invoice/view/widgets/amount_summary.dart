import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/sale_invoice/controller/sale_invoice_controller.dart';

class AmountSummary extends StatelessWidget {
  final SaleInvoiceController controller;

  const AmountSummary({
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
              color: AppColor.infoColor.withOpacity(0.1),
              borderRadius: AppRadius.all(8.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calculate,
                  color: AppColor.infoColor,
                  size: 20.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Amount Summary',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.infoColor,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ),
          Spacing.h(16.h),
          
          // Form fields
          _buildResponsiveFormFields(),
        ],
      ),
    );
  }

  Widget _buildResponsiveFormFields() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return _buildMobileFormFields();
        } else {
          return _buildDesktopFormFields();
        }
      },
    );
  }

  Widget _buildMobileFormFields() {
    return Column(
      children: [
        // Total Amount
        Obx(() => MyTextField(
          controller: TextEditingController(text: '₹${controller.totalAmount.value.toStringAsFixed(2)}'),
          headerText: 'Total Amount',
          hintText: '₹0.00',
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
          enabled: false,
        )),
        Spacing.h(12.h),
        
        // Discount section
        _buildDiscountSection(),
        Spacing.h(12.h),
        
        // Tax dropdown
        _buildTaxDropdown(),
        Spacing.h(12.h),
        
        // Tax section
        _buildTaxSection(),
        Spacing.h(12.h),
        
        // Net Amount
        Obx(() => MyTextField(
          controller: TextEditingController(text: '₹${controller.netAmount.value.toStringAsFixed(2)}'),
          headerText: 'Net Amount',
          hintText: '₹0.00',
          prefixIcon: Icon(Icons.calculate, color: AppColor.primaryColor, size: 20.sp),
          enabled: false,
        )),
        Spacing.h(12.h),
        
        // Payment section
        _buildPaymentSection(),
        Spacing.h(12.h),
        
        // Balance
        Obx(() => MyTextField(
          controller: TextEditingController(text: '₹${controller.balance.value.toStringAsFixed(2)}'),
          headerText: 'Balance',
          hintText: '₹0.00',
          prefixIcon: Icon(Icons.account_balance_wallet, color: AppColor.primaryColor, size: 20.sp),
          enabled: false,
        )),
        Spacing.h(12.h),
        
        // Remark
        MyTextField(
          controller: controller.remarkController,
          headerText: 'Remark',
          hintText: 'Enter any remarks',
          prefixIcon: Icon(Icons.note, color: AppColor.primaryColor, size: 20.sp),
        ),
      ],
    );
  }

  Widget _buildDesktopFormFields() {
    return Column(
      children: [
        // First row - Total Amount and Discount
        Row(
          children: [
            Expanded(
              child: Obx(() => MyTextField(
                controller: TextEditingController(text: '₹${controller.totalAmount.value.toStringAsFixed(2)}'),
                headerText: 'Total Amount',
                hintText: '₹0.00',
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                enabled: false,
              )),
            ),
            Spacing.w(12.w),
            Expanded(child: _buildDiscountSection()),
          ],
        ),
        Spacing.h(16.h),
        
        // Tax dropdown
        _buildTaxDropdown(),
        Spacing.h(16.h),
        
        // Tax section
        _buildTaxSection(),
        Spacing.h(16.h),
        
        // Third row - Net Amount and Payment
        Row(
          children: [
            Expanded(
              child: Obx(() => MyTextField(
                controller: TextEditingController(text: '₹${controller.netAmount.value.toStringAsFixed(2)}'),
                headerText: 'Net Amount',
                hintText: '₹0.00',
                prefixIcon: Icon(Icons.calculate, color: AppColor.primaryColor, size: 20.sp),
                enabled: false,
              )),
            ),
            Spacing.w(12.w),
            Expanded(child: _buildPaymentSection()),
          ],
        ),
        Spacing.h(16.h),
        
        // Fourth row - Balance and Remark
        Row(
          children: [
            Expanded(
              child: Obx(() => MyTextField(
                controller: TextEditingController(text: '₹${controller.balance.value.toStringAsFixed(2)}'),
                headerText: 'Balance',
                hintText: '₹0.00',
                prefixIcon: Icon(Icons.account_balance_wallet, color: AppColor.primaryColor, size: 20.sp),
                enabled: false,
              )),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.remarkController,
                headerText: 'Remark',
                hintText: 'Enter any remarks',
                prefixIcon: Icon(Icons.note, color: AppColor.primaryColor, size: 20.sp),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDiscountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.discountController,
                headerText: 'Discount',
                hintText: '0',
                prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
                onChanged: (_) => controller.calculateAmounts(),
              ),
            ),
            Spacing.w(8.w),
            GestureDetector(
              onTap: controller.toggleDiscountType,
              child: Container(
                padding: AppPaddings.all(8.w),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(8.r),
                  border: Border.all(color: AppColor.primaryColor),
                ),
                child: Obx(() => Text(
                  controller.isDiscountPercentage.value ? '%' : '₹',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.primaryColor,
                    fontSize: 14.sp,
                  ),
                )),
              ),
            ),
          ],
        ),
        Spacing.h(4.h),
        Obx(() => Text(
          controller.isDiscountPercentage.value 
              ? 'Discount as percentage' 
              : 'Discount as fixed amount',
          style: MyTextTheme.smallBCN.copyWith(
            color: AppColor.textSecondary,
            fontSize: 12.sp,
          ),
        )),
      ],
    );
  }

  Widget _buildTaxSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tax type toggle
        Row(
          children: [
            Text(
              'Tax Type:',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 14.sp,
              ),
            ),
            Spacing.w(12.w),
            GestureDetector(
              onTap: controller.toggleTaxType,
              child: Container(
                padding: AppPaddings.symmetric(h: 12.w, v: 6.h),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(8.r),
                  border: Border.all(color: AppColor.primaryColor),
                ),
                child: Obx(() => Text(
                  controller.selectedTaxType.value,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.primaryColor,
                    fontSize: 12.sp,
                  ),
                )),
              ),
            ),
          ],
        ),
        Spacing.h(12.h),
        
        // Tax fields
        Obx(() {
          if (controller.selectedTaxType.value == 'CGST/SGST') {
            return Row(
              children: [
                Expanded(
                  child: MyTextField(
                    controller: controller.cgstController,
                    headerText: 'CGST (%)',
                    hintText: '0',
                    prefixIcon: Icon(Icons.percent, color: AppColor.primaryColor, size: 20.sp),
                    onChanged: (_) => controller.calculateAmounts(),
                    enabled: controller.selectedTax.value.isEmpty, // Disable if tax option is selected
                  ),
                ),
                Spacing.w(12.w),
                Expanded(
                  child: MyTextField(
                    controller: controller.sgstController,
                    headerText: 'SGST (%)',
                    hintText: '0',
                    prefixIcon: Icon(Icons.percent, color: AppColor.primaryColor, size: 20.sp),
                    onChanged: (_) => controller.calculateAmounts(),
                    enabled: controller.selectedTax.value.isEmpty, // Disable if tax option is selected
                  ),
                ),
              ],
            );
          } else {
            return MyTextField(
              controller: controller.igstController,
              headerText: 'IGST (%)',
              hintText: '0',
              prefixIcon: Icon(Icons.percent, color: AppColor.primaryColor, size: 20.sp),
              onChanged: (_) => controller.calculateAmounts(),
              enabled: controller.selectedTax.value.isEmpty, // Disable if tax option is selected
            );
          }
        }),
        Spacing.h(8.h),
        Obx(() {
          if (controller.selectedTax.value.isNotEmpty) {
            return Text(
              'Tax fields are auto-calculated based on selected tax option',
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.infoColor,
                fontSize: 12.sp,
              ),
            );
          } else {
            return Text(
              'Enter tax percentages manually or select a tax option above',
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textSecondary,
                fontSize: 12.sp,
              ),
            );
          }
        }),
      ],
    );
  }

  Widget _buildPaymentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Payment Mode
        _buildPaymentModeDropdown(),
        Spacing.h(12.h),
        
        // Paid Amount
        MyTextField(
          controller: controller.paidAmountController,
          headerText: 'Paid Amount',
          hintText: '0',
          prefixIcon: Icon(Icons.payment, color: AppColor.primaryColor, size: 20.sp),
          onChanged: (_) => controller.calculateAmounts(),
        ),
      ],
    );
  }

  Widget _buildPaymentModeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment Mode',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontSize: 14.sp,
          ),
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
              prefixIcon: Icon(Icons.payment, color: AppColor.primaryColor, size: 20.sp),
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
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select a payment mode';
              }
              return null;
            },
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            isExpanded: true,
            menuMaxHeight: 300.h,
          )),
        ),
      ],
    );
  }

  Widget _buildTaxDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Tax Option',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontSize: 14.sp,
          ),
        ),
        Spacing.h(8.h),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.borderColor),
            borderRadius: AppRadius.all(8.r),
          ),
          child: Obx(() => DropdownButtonFormField<String>(
            value: controller.selectedTax.value.isEmpty ? null : controller.selectedTax.value,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.percent, color: AppColor.primaryColor, size: 20.sp),
              hintText: 'Select Tax Option',
              hintStyle: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
                fontSize: 14.sp,
              ),
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            ),
            items: controller.getTaxOptions().map((String tax) {
              return DropdownMenuItem<String>(
                value: tax,
                child: Text(
                  tax,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              );
            }).toList(),
            onChanged: (value) {
              controller.selectedTax.value = value ?? '';
              controller.calculateAmounts();
            },
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            isExpanded: true,
            menuMaxHeight: 300.h,
          )),
        ),
        Spacing.h(4.h),
        Text(
          'Select a tax option to auto-calculate CGST/SGST or IGST',
          style: MyTextTheme.smallBCN.copyWith(
            color: AppColor.textSecondary,
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}
