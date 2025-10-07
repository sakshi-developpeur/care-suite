import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/purchase_invoice/controller/purchase_invoice_controller.dart';
import 'package:intl/intl.dart';

class PurchaseDetailsForm extends StatelessWidget {
  final PurchaseInvoiceController controller;

  const PurchaseDetailsForm({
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
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: AppPaddings.all(12.w),
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withOpacity(0.1),
                borderRadius: AppRadius.all(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.receipt_long,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  Spacing.w(8.w),
                  Text(
                    'Purchase Details',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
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
        // Bill Number
        MyTextField(
          controller: controller.billNoController,
          headerText: 'Bill No.',
          hintText: 'Bill Number',
          prefixIcon: Icon(Icons.receipt, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateBillNo,
        ),
        Spacing.h(12.h),
        
        // Purchase Date
        GestureDetector(
          onTap: () => _selectDate(context, controller.purDateController),
          child: MyTextField(
            controller: controller.purDateController,
            headerText: 'Pur Date',
            hintText: 'yyyy-mm-dd',
            prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: Icon(Icons.calendar_today, color: AppColor.textSecondary, size: 20.sp),
            enabled: false, // Make it read-only to show it's a date picker
          ),
        ),
        Spacing.h(12.h),
        
        // Bill Date
        GestureDetector(
          onTap: () => _selectDate(context, controller.billDateController),
          child: MyTextField(
            controller: controller.billDateController,
            headerText: 'Bill Date',
            hintText: 'yyyy-mm-dd',
            prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: Icon(Icons.calendar_today, color: AppColor.textSecondary, size: 20.sp),
            enabled: false, // Make it read-only to show it's a date picker
          ),
        ),
        Spacing.h(12.h),
        
        // Supplier Dropdown
        _buildSupplierDropdown(),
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
                controller: controller.billNoController,
                headerText: 'Bill No.',
                hintText: 'Bill Number',
                prefixIcon: Icon(Icons.receipt, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateBillNo,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: GestureDetector(
                onTap: () => _selectDate(context, controller.purDateController),
                child: MyTextField(
                  controller: controller.purDateController,
                  headerText: 'Pur Date',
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
              child: GestureDetector(
                onTap: () => _selectDate(context, controller.billDateController),
                child: MyTextField(
                  controller: controller.billDateController,
                  headerText: 'Bill Date',
                  hintText: 'yyyy-mm-dd',
                  prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
                  suffixIcon: Icon(Icons.calendar_today, color: AppColor.textSecondary, size: 20.sp),
                  enabled: false, // Make it read-only to show it's a date picker
                ),
              ),
            ),
            Spacing.w(12.w),
            Expanded(child: _buildSupplierDropdown()),
          ],
        ),
        Spacing.h(16.h),

      ],
    );
  }

  Widget _buildSupplierDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Supplier',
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
            value: controller.selectedSupplier.value.isEmpty ? null : controller.selectedSupplier.value,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.people, color: AppColor.primaryColor, size: 20.sp),
              hintText: 'Select the Supplier',
              hintStyle: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
                fontSize: 14.sp,
              ),
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            ),
            items: controller.getSupplierOptions().map((String supplier) {
              return DropdownMenuItem<String>(
                value: supplier,
                child: Text(
                  supplier,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: (value) => controller.selectedSupplier.value = value ?? '',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select a supplier';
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
