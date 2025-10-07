import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/purchase_invoice/controller/purchase_invoice_controller.dart';
import 'package:intl/intl.dart';

class MedicineDetailsForm extends StatelessWidget {
  final PurchaseInvoiceController controller;

  const MedicineDetailsForm({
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
      child: Form(
        key: controller.medicineFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: AppPaddings.all(12.w),
              decoration: BoxDecoration(
                color: AppColor.successColor.withOpacity(0.1),
                borderRadius: AppRadius.all(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.medication,
                    color: AppColor.successColor,
                    size: 20.sp,
                  ),
                  Spacing.w(8.w),
                  Text(
                    'Medicine Details',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.successColor,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
            ),
            Spacing.h(16.h),
            
            // Form fields
            _buildResponsiveFormFields(),
            Spacing.h(20.h),
            
            // Add button
            _buildAddButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveFormFields() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return _buildMobileFormFields(context);
        } else {
          return _buildDesktopFormFields(context);
        }
      },
    );
  }

  Widget _buildMobileFormFields(BuildContext context) {
    return Column(
      children: [
        // Medicine Name
        MyTextField(
          controller: controller.medicineNameController,
          headerText: 'Medicine Name',
          hintText: 'Enter medicine name',
          prefixIcon: Icon(Icons.medication, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateMedicineName,
        ),
        Spacing.h(12.h),
        
        // Batch Number
        MyTextField(
          controller: controller.batchNoController,
          headerText: 'Batch Number',
          hintText: 'Enter batch number',
          prefixIcon: Icon(Icons.qr_code, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateBatchNo,
        ),
        Spacing.h(12.h),
        
        // Expiry Date
        GestureDetector(
          onTap: () => _selectDate(context, controller.expiryDateController),
          child: MyTextField(
            controller: controller.expiryDateController,
            headerText: 'Expiry Date',
            hintText: 'yyyy-mm-dd',
            prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: Icon(Icons.calendar_today, color: AppColor.textSecondary, size: 20.sp),
            enabled: false, // Make it read-only to show it's a date picker
          ),
        ),
        Spacing.h(12.h),
        
        // Unit and Quantity row
        Row(
          children: [
            Expanded(
              child: _buildUnitDropdown(),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.quantityController,
                headerText: 'Quantity',
                hintText: '0',
                prefixIcon: Icon(Icons.numbers, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateQuantity,
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
          ],
        ),
        Spacing.h(12.h),
        
        // Rate and MRP row
        Row(
          children: [
            Expanded(
              child: Obx(() => MyTextField(
                controller: controller.rateController,
                headerText: controller.getRateLabel(),
                hintText: '0',
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateRate,
                onChanged: (_) => controller.calculateItemAmounts(),
              )),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.mrpController,
                headerText: 'MRP',
                hintText: '0',
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateMRP,
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
          ],
        ),
        Spacing.h(12.h),
        
        // Item Discount and Tax row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.itemDiscountController,
                headerText: 'Item Discount Amount',
                hintText: '0',
                prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: _buildTaxDropdown(),
            ),
          ],
        ),
        Spacing.h(12.h),
        
        // Net Amount and Amount row
        Row(
          children: [
            Expanded(
              child: Obx(() => MyTextField(
                controller: TextEditingController(text: controller.itemNetAmount.value.toStringAsFixed(2)),
                headerText: 'Net Amount',
                hintText: '0.00',
                prefixIcon: Icon(Icons.calculate, color: AppColor.primaryColor, size: 20.sp),
                enabled: false,
              )),
            ),
            Spacing.w(12.w),
            Expanded(
              child: Obx(() => MyTextField(
                controller: TextEditingController(text: '₹${controller.itemAmount.value.toStringAsFixed(2)}'),
                headerText: 'Amount',
                hintText: '₹0.00',
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                enabled: false,
              )),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopFormFields(BuildContext context) {
    return Column(
      children: [
        // First row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.medicineNameController,
                headerText: 'Medicine Name',
                hintText: 'Enter medicine name',
                prefixIcon: Icon(Icons.medication, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateMedicineName,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.batchNoController,
                headerText: 'Batch Number',
                hintText: 'Enter batch number',
                prefixIcon: Icon(Icons.qr_code, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateBatchNo,
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Second row
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => _selectDate(context, controller.expiryDateController),
                child: MyTextField(
                  controller: controller.expiryDateController,
                  headerText: 'Expiry Date',
                  hintText: 'yyyy-mm-dd',
                  prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
                  suffixIcon: Icon(Icons.calendar_today, color: AppColor.textSecondary, size: 20.sp),
                  enabled: false, // Make it read-only to show it's a date picker
                ),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: _buildUnitDropdown(),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Third row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.quantityController,
                headerText: 'Quantity',
                hintText: '0',
                prefixIcon: Icon(Icons.numbers, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateQuantity,
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: Obx(() => MyTextField(
                controller: controller.rateController,
                headerText: controller.getRateLabel(),
                hintText: '0',
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateRate,
                onChanged: (_) => controller.calculateItemAmounts(),
              )),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Fourth row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.mrpController,
                headerText: 'MRP',
                hintText: '0',
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateMRP,
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.itemDiscountController,
                headerText: 'Item Discount Amount',
                hintText: '0',
                prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Fifth row
        Row(
          children: [
            Expanded(
              child: _buildTaxDropdown(),
            ),
            Spacing.w(12.w),
            Expanded(
              child: Obx(() => MyTextField(
                controller: TextEditingController(text: controller.itemNetAmount.value.toStringAsFixed(2)),
                headerText: 'Net Amount',
                hintText: '0.00',
                prefixIcon: Icon(Icons.calculate, color: AppColor.primaryColor, size: 20.sp),
                enabled: false,
              )),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Sixth row
        Row(
          children: [
            Expanded(
              child: Obx(() => MyTextField(
                controller: TextEditingController(text: '₹${controller.itemAmount.value.toStringAsFixed(2)}'),
                headerText: 'Amount',
                hintText: '₹0.00',
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                enabled: false,
              )),
            ),
            Spacing.w(12.w),
            Expanded(child: Container()), // Empty space for alignment
          ],
        ),
      ],
    );
  }

  Widget _buildUnitDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Unit',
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
            value: controller.selectedUnit.value.isEmpty ? null : controller.selectedUnit.value,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.straighten, color: AppColor.primaryColor, size: 20.sp),
              hintText: 'Select Unit',
              hintStyle: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
                fontSize: 14.sp,
              ),
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            ),
            items: controller.units.map((String unit) {
              return DropdownMenuItem<String>(
                value: unit,
                child: Text(
                  unit,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
              );
            }).toList(),
            onChanged: (value) {
              controller.selectedUnit.value = value ?? '';
              controller.calculateItemAmounts();
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select a unit';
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
          'Tax%',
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
              hintText: 'Select an option',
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
            onChanged: (value) => controller.selectedTax.value = value ?? '',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select a tax percentage';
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

  Widget _buildAddButton() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return SizedBox(
            width: double.infinity,
            child: MyElevatedButton(
              text: 'Add',
              onPressed: controller.addMedicineItem,
              backgroundColor: AppColor.primaryColor,
              textColor: AppColor.surfaceColor,
              icon: Icon(Icons.add, color: AppColor.surfaceColor, size: 20.sp),
            ),
          );
        } else {
          return Row(
            children: [
              Expanded(
                child: MyElevatedButton(
                  text: 'Add',
                  onPressed: controller.addMedicineItem,
                  backgroundColor: AppColor.primaryColor,
                  textColor: AppColor.surfaceColor,
                  icon: Icon(Icons.add, color: AppColor.surfaceColor, size: 20.sp),
                ),
              ),
            ],
          );
        }
      },
    );
  }

  Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: AppColor.surfaceColor,
              surface: AppColor.surfaceColor,
              onSurface: AppColor.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      controller.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }
}
