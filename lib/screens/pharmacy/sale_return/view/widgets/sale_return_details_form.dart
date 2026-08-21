import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/sale_return/controller/sale_return_controller.dart';
import 'package:intl/intl.dart';

class SaleReturnDetailsForm extends StatelessWidget {
  final SaleReturnController controller;

  const SaleReturnDetailsForm({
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
                    Icons.assignment_return,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  Spacing.w(8.w),
                  Text(
                    'Sale Return Details',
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
            _buildResponsiveFormFields(context),
          ],
        ),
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
        // Sale Date
        GestureDetector(
          onTap: () => _selectDate(context, controller.saleDateController),
          child: MyTextField(
            controller: controller.saleDateController,
            headerText: 'Sale Date',
            hintText: 'yyyy-mm-dd',
            prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: Icon(Icons.calendar_today, color: AppColor.textSecondary, size: 20.sp),
            enabled: false, // Make it read-only to show it's a date picker
          ),
        ),
        Spacing.h(12.h),
        
        // Customer Type
        MyTextField(
          controller: controller.customerTypeController,
          headerText: 'Customer Type',
          hintText: 'Enter customer type',
          prefixIcon: Icon(Icons.category, color: AppColor.primaryColor, size: 20.sp),
        ),
        Spacing.h(12.h),
        
        // Customer Name
        MyTextField(
          controller: controller.customerNameController,
          headerText: 'Customer Name',
          hintText: 'Enter customer name',
          prefixIcon: Icon(Icons.person, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateCustomerName,
        ),
        Spacing.h(12.h),
        
        // Doctor Name
        MyTextField(
          controller: controller.doctorNameController,
          headerText: 'Doctor Name',
          hintText: 'Enter doctor name',
          prefixIcon: Icon(Icons.medical_services, color: AppColor.primaryColor, size: 20.sp),
        ),
        Spacing.h(12.h),
        
        // Return Reason
        MyTextField(
          controller: controller.returnReasonController,
          headerText: 'Return Reason',
          hintText: 'Enter reason for return',
          prefixIcon: Icon(Icons.info_outline, color: AppColor.primaryColor, size: 20.sp),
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
              child: GestureDetector(
                onTap: () => _selectDate(context, controller.saleDateController),
                child: MyTextField(
                  controller: controller.saleDateController,
                  headerText: 'Sale Date',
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
                controller: controller.customerTypeController,
                headerText: 'Customer Type',
                hintText: 'Enter customer type',
                prefixIcon: Icon(Icons.category, color: AppColor.primaryColor, size: 20.sp),
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Second row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.customerNameController,
                headerText: 'Customer Name',
                hintText: 'Enter customer name',
                prefixIcon: Icon(Icons.person, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateCustomerName,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.doctorNameController,
                headerText: 'Doctor Name',
                hintText: 'Enter doctor name',
                prefixIcon: Icon(Icons.medical_services, color: AppColor.primaryColor, size: 20.sp),
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Third row - Return Reason
        MyTextField(
          controller: controller.returnReasonController,
          headerText: 'Return Reason',
          hintText: 'Enter reason for return',
          prefixIcon: Icon(Icons.info_outline, color: AppColor.primaryColor, size: 20.sp),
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
