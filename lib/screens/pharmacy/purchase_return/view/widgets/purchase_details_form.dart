import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/purchase_return/controller/purchase_return_controller.dart';

class PurchaseDetailsForm extends StatelessWidget {
  final PurchaseReturnController controller;
  const PurchaseDetailsForm({super.key, required this.controller});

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
        key: controller.purchaseDetailsFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Purchase Return Details', AppColor.overdueColor),
            Spacing.h(16.h),
            
            // Form fields
            _buildResponsiveFormFields(context),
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
            Icons.assignment_return,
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
        // Bill Number
        MyTextField(
          controller: controller.billNoController,
          headerText: 'Bill No.',
          hintText: 'Bill Number',
          prefixIcon: Icon(Icons.receipt, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateBillNo,
        ),
        Spacing.h(12.h),

        // Purchase Return Date
        GestureDetector(
          onTap: () => controller.selectDate(context, controller.purDateController),
          child: MyTextField(
            controller: controller.purDateController,
            headerText: 'Pur Return Date',
            hintText: 'yyyy-mm-dd',
            prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: Icon(Icons.calendar_today, color: AppColor.textSecondary, size: 20.sp),
            enabled: false, // Make it read-only to show it's a date picker
          ),
        ),
        Spacing.h(12.h),

        // Bill Date
        GestureDetector(
          onTap: () => controller.selectDate(context, controller.billDateController),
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
        Spacing.h(12.h),

        // Return Reason
        MyTextField(
          controller: controller.returnReasonController,
          headerText: 'Return Reason',
          hintText: 'Enter reason for return (e.g., Damaged, Expired, Wrong Item)',
          prefixIcon: Icon(Icons.info_outline, color: AppColor.overdueColor, size: 20.sp),
          maxLine: 2,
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
                onTap: () => controller.selectDate(context, controller.purDateController),
                child: MyTextField(
                  controller: controller.purDateController,
                  headerText: 'Pur Return Date',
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
                onTap: () => controller.selectDate(context, controller.billDateController),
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

        // Third row - Return Reason
        MyTextField(
          controller: controller.returnReasonController,
          headerText: 'Return Reason',
          hintText: 'Enter reason for return (e.g., Damaged, Expired, Wrong Item)',
          prefixIcon: Icon(Icons.info_outline, color: AppColor.overdueColor, size: 20.sp),
          maxLine: 2,
        ),
      ],
    );
  }

  Widget _buildSupplierDropdown() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: AppRadius.all(8.r),
          border: Border.all(color: AppColor.borderColor, width: 1.w),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedSupplier.value.isEmpty ? null : controller.selectedSupplier.value,
          hint: Text(
            'Select Supplier',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'Supplier',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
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
        ),
      ),
    );
  }
}
