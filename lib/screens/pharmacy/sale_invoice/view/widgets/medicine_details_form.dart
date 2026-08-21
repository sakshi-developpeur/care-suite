import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/sale_invoice/controller/sale_invoice_controller.dart';
import 'package:intl/intl.dart';

class MedicineDetailsForm extends StatelessWidget {
  final SaleInvoiceController controller;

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
        
        // Quantity and Packet/Pcs row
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
              child: MyTextField(
                controller: controller.packetOrPcsController,
                headerText: 'Packet/Pcs',
                hintText: '0',
                prefixIcon: Icon(Icons.inventory, color: AppColor.primaryColor, size: 20.sp),
              ),
            ),
          ],
        ),
        Spacing.h(12.h),
        
        // Rate
        MyTextField(
          controller: controller.rateController,
          headerText: 'Rate',
          hintText: '0',
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateRate,
          onChanged: (_) => controller.calculateItemAmounts(),
        ),
        Spacing.h(12.h),
        
        // Amount (calculated)
        Obx(() => MyTextField(
          controller: TextEditingController(text: '₹${controller.itemAmount.value.toStringAsFixed(2)}'),
          headerText: 'Amount',
          hintText: '₹0.00',
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
          enabled: false,
        )),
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
        Spacing.h(16.h),
        
        // Third row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.packetOrPcsController,
                headerText: 'Packet/Pcs',
                hintText: '0',
                prefixIcon: Icon(Icons.inventory, color: AppColor.primaryColor, size: 20.sp),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.rateController,
                headerText: 'Rate',
                hintText: '0',
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateRate,
                onChanged: (_) => controller.calculateItemAmounts(),
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Fourth row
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

  Widget _buildAddButton() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return SizedBox(
            width: double.infinity,
            child: MyElevatedButton(
              text: 'Add Item',
              onPressed: controller.addMedicineItem,
              backgroundColor: AppColor.successColor,
              textColor: AppColor.surfaceColor,
              icon: Icon(Icons.add, color: AppColor.surfaceColor, size: 20.sp),
            ),
          );
        } else {
          return Row(
            children: [
              Expanded(
                child: MyElevatedButton(
                  text: 'Add Item',
                  onPressed: controller.addMedicineItem,
                  backgroundColor: AppColor.successColor,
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
