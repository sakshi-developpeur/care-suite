import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/purchase_return/controller/purchase_return_controller.dart';

class MedicineDetailsForm extends StatelessWidget {
  final PurchaseReturnController controller;
  const MedicineDetailsForm({super.key, required this.controller});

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
        key: controller.medicineDetailsFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Medicine Return Details', AppColor.overdueColor),
            Spacing.h(16.h),
            
            // Form fields
            _buildResponsiveFormFields(context),
            Spacing.h(20.h),
            
            // Add button
            _buildAddButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Container(
      padding: AppPaddings.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(8.r),
        border: Border.all(
          color: color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.medication,
            color: color,
            size: 20.sp,
          ),
          Spacing.w(8.w),
          Text(
            title,
            style: MyTextTheme.mediumBCB.copyWith(
              color: color,
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponsiveFormFields(BuildContext context) {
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
          prefixIcon: Icon(Icons.medical_services, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateMedicineName,
        ),
        Spacing.h(12.h),

        // Batch Number
        MyTextField(
          controller: controller.batchNoController,
          headerText: 'Batch No.',
          hintText: 'Enter batch number',
          prefixIcon: Icon(Icons.qr_code, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateBatchNo,
        ),
        Spacing.h(12.h),

        // Expiry Date
        GestureDetector(
          onTap: () => controller.selectDate(context, controller.expiryDateController),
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
            Expanded(child: _buildUnitDropdown()),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.quantityController,
                headerText: 'Quantity',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.numbers, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateNumber(value, 'Quantity'),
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
                headerText: controller.getRatePerLabel(),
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
                keyboardType: TextInputType.number,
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
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
            Spacing.w(12.w),
            Expanded(child: _buildTaxDropdown()),
          ],
        ),
        Spacing.h(12.h),

        // Return Status row
        _buildReturnStatusDropdown(),
        Spacing.h(12.h),

        // Net Amount and Amount row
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
            Expanded(
              child: Obx(() => MyTextField(
                controller: TextEditingController(text: '₹${controller.itemNetAmount.value.toStringAsFixed(2)}'),
                headerText: 'Net Amount',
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
              flex: 2,
              child: MyTextField(
                controller: controller.medicineNameController,
                headerText: 'Medicine Name',
                hintText: 'Enter medicine name',
                prefixIcon: Icon(Icons.medical_services, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateMedicineName,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.batchNoController,
                headerText: 'Batch No.',
                hintText: 'Enter batch number',
                prefixIcon: Icon(Icons.qr_code, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateBatchNo,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: GestureDetector(
                onTap: () => controller.selectDate(context, controller.expiryDateController),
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
          ],
        ),
        Spacing.h(16.h),

        // Second row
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
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.numbers, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateNumber(value, 'Quantity'),
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: Obx(() => MyTextField(
                controller: controller.rateController,
                headerText: controller.getRatePerLabel(),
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
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateMRP,
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
          ],
        ),
        Spacing.h(16.h),

        // Third row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.itemDiscountController,
                headerText: 'Item Discount Amount',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
            Spacing.w(12.w),
            Expanded(child: _buildTaxDropdown()),
            Spacing.w(12.w),
            Expanded(child: _buildReturnStatusDropdown()),
          ],
        ),
        Spacing.h(16.h),

        // Fourth row - Amounts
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
            Expanded(
              child: Obx(() => MyTextField(
                controller: TextEditingController(text: '₹${controller.itemNetAmount.value.toStringAsFixed(2)}'),
                headerText: 'Net Amount',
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

  Widget _buildUnitDropdown() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: AppRadius.all(8.r),
          border: Border.all(color: AppColor.borderColor, width: 1.w),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedUnit.value,
          hint: Text(
            'Select Unit',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'Unit',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            border: InputBorder.none,
            contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
          ),
          items: ['Pieces', 'Packet'].map((String unit) {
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
            controller.selectedUnit.value = value ?? 'Pieces';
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
          menuMaxHeight: 200.h,
        ),
      ),
    );
  }

  Widget _buildTaxDropdown() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: AppRadius.all(8.r),
          border: Border.all(color: AppColor.borderColor, width: 1.w),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedTax.value.isEmpty ? null : controller.selectedTax.value,
          hint: Text(
            'Select Tax %',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'Tax %',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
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
            controller.calculateItemAmounts();
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select tax %';
            }
            return null;
          },
          style: MyTextTheme.mediumBCN.copyWith(
            color: AppColor.textPrimary,
            fontSize: 14.sp,
          ),
          isExpanded: true,
          menuMaxHeight: 200.h,
        ),
      ),
    );
  }

  Widget _buildReturnStatusDropdown() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: AppRadius.all(8.r),
          border: Border.all(color: AppColor.borderColor, width: 1.w),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedReturnStatus.value,
          hint: Text(
            'Select Return Status',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'Return Status',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            border: InputBorder.none,
            contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
          ),
          items: ['Damaged', 'Expired', 'Wrong Item', 'Defective', 'Overstock', 'Other'].map((String status) {
            return DropdownMenuItem<String>(
              value: status,
              child: Text(
                status,
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 14.sp,
                ),
              ),
            );
          }).toList(),
          onChanged: (value) => controller.selectedReturnStatus.value = value ?? 'Damaged',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select return status';
            }
            return null;
          },
          style: MyTextTheme.mediumBCN.copyWith(
            color: AppColor.textPrimary,
            fontSize: 14.sp,
          ),
          isExpanded: true,
          menuMaxHeight: 200.h,
        ),
      ),
    );
  }

  Widget _buildAddButton() {
    return Center(
      child: MyElevatedButton(
        text: 'Add Medicine Item',
        onPressed: controller.addMedicineItem,
        backgroundColor: AppColor.successColor,
        textColor: AppColor.surfaceColor,
        icon: Icon(Icons.add, color: AppColor.surfaceColor, size: 20.sp),
      ),
    );
  }
}
