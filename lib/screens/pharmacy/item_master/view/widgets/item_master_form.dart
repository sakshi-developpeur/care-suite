import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/item_master/controller/item_master_controller.dart';

class ItemMasterForm extends StatelessWidget {
  final ItemMasterController controller;
  const ItemMasterForm({super.key, required this.controller});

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
            _buildSectionHeader('Item Master Details', AppColor.primaryColor),
            Spacing.h(16.h),
            _buildResponsiveFormFields(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Row(
      children: [
        Icon(Icons.inventory, color: color, size: 24.sp),
        Spacing.w(8.w),
        Text(
          title,
          style: MyTextTheme.mediumBCB.copyWith(
            color: color,
            fontSize: 18.sp,
          ),
        ),
      ],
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
        // Row 1: Item Status, Item Name, Category Name
        _buildItemStatusDropdown(),
        Spacing.h(12.h),
        MyTextField(
          controller: controller.itemNameController,
          headerText: 'Item Name',
          hintText: 'Enter item name',
          prefixIcon: Icon(Icons.medical_services, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateItemName,
        ),
        Spacing.h(12.h),
        _buildCategoryDropdown(),
        Spacing.h(12.h),

        // Row 2: Company Name, Rack No, HSN/SAC
        _buildCompanyDropdown(),
        Spacing.h(12.h),
        MyTextField(
          controller: controller.rackNoController,
          headerText: 'Rack No',
          hintText: 'Enter rack number',
          prefixIcon: Icon(Icons.location_on, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateRequired(value, 'Rack No'),
        ),
        Spacing.h(12.h),
        _buildHsnDropdown(),
        Spacing.h(12.h),

        // Row 3: Tax Slab, Conversion, MRP
        _buildTaxDropdown(),
        Spacing.h(12.h),
        MyTextField(
          controller: controller.conversionController,
          headerText: 'Conversion',
          hintText: 'Enter conversion',
          prefixIcon: Icon(Icons.transform, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateRequired(value, 'Conversion'),
        ),
        Spacing.h(12.h),
        MyTextField(
          controller: controller.mrpController,
          headerText: 'MRP',
          hintText: '0',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateNumber(value, 'MRP'),
        ),
        Spacing.h(12.h),

        // Row 4: Pur.Rate, Cost/PCS, Re-Order Qty
        MyTextField(
          controller: controller.purchaseRateController,
          headerText: 'Pur.Rate',
          hintText: '0',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateNumber(value, 'Purchase Rate'),
        ),
        Spacing.h(12.h),
        MyTextField(
          controller: controller.costPerPcsController,
          headerText: 'Cost / PCS',
          hintText: '0',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateInteger(value, 'Cost per PCS'),
        ),
        Spacing.h(12.h),
        MyTextField(
          controller: controller.reOrderQtyController,
          headerText: 'Re-Order Qty',
          hintText: '0',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.inventory_2, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateInteger(value, 'Re-Order Quantity'),
        ),
        Spacing.h(12.h),

        // Row 5: Max Qty, Discount Applicable, Item Disc 1
        MyTextField(
          controller: controller.maxQtyController,
          headerText: 'Max Qty',
          hintText: '0',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.inventory, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateInteger(value, 'Max Quantity'),
        ),
        Spacing.h(12.h),
        _buildDiscountApplicableDropdown(),
        Spacing.h(12.h),
        MyTextField(
          controller: controller.itemDisc1Controller,
          headerText: 'Item Disc 1',
          hintText: '0',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateNumber(value, 'Item Discount 1'),
        ),
        Spacing.h(12.h),

        // Row 6: Item Disc 2, Max Disc %, Max Margin %
        MyTextField(
          controller: controller.itemDisc2Controller,
          headerText: 'Item Disc 2',
          hintText: '0',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateNumber(value, 'Item Discount 2'),
        ),
        Spacing.h(12.h),
        MyTextField(
          controller: controller.maxDiscController,
          headerText: 'Max Disc %',
          hintText: '0',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.percent, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateNumber(value, 'Max Discount %'),
        ),
        Spacing.h(12.h),
        MyTextField(
          controller: controller.minMarginController,
          headerText: 'Max Margin %',
          hintText: '0',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.trending_up, color: AppColor.primaryColor, size: 20.sp),
          validator: (value) => controller.validateNumber(value, 'Max Margin %'),
        ),
      ],
    );
  }

  Widget _buildDesktopFormFields(BuildContext context) {
    return Column(
      children: [
        // Row 1: Item Status, Item Name, Category Name
        Row(
          children: [
            Expanded(child: _buildItemStatusDropdown()),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.itemNameController,
                headerText: 'Item Name',
                hintText: 'Enter item name',
                prefixIcon: Icon(Icons.medical_services, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateItemName,
              ),
            ),
            Spacing.w(12.w),
            Expanded(child: _buildCategoryDropdown()),
          ],
        ),
        Spacing.h(16.h),

        // Row 2: Company Name, Rack No, HSN/SAC
        Row(
          children: [
            Expanded(child: _buildCompanyDropdown()),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.rackNoController,
                headerText: 'Rack No',
                hintText: 'Enter rack number',
                prefixIcon: Icon(Icons.location_on, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateRequired(value, 'Rack No'),
              ),
            ),
            Spacing.w(12.w),
            Expanded(child: _buildHsnDropdown()),
          ],
        ),
        Spacing.h(16.h),

        // Row 3: Tax Slab, Conversion, MRP
        Row(
          children: [
            Expanded(child: _buildTaxDropdown()),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.conversionController,
                headerText: 'Conversion',
                hintText: 'Enter conversion',
                prefixIcon: Icon(Icons.transform, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateRequired(value, 'Conversion'),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.mrpController,
                headerText: 'MRP',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateNumber(value, 'MRP'),
              ),
            ),
          ],
        ),
        Spacing.h(16.h),

        // Row 4: Pur.Rate, Cost/PCS, Re-Order Qty
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.purchaseRateController,
                headerText: 'Pur.Rate',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateNumber(value, 'Purchase Rate'),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.costPerPcsController,
                headerText: 'Cost / PCS',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateInteger(value, 'Cost per PCS'),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.reOrderQtyController,
                headerText: 'Re-Order Qty',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.inventory_2, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateInteger(value, 'Re-Order Quantity'),
              ),
            ),
          ],
        ),
        Spacing.h(16.h),

        // Row 5: Max Qty, Discount Applicable, Item Disc 1
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.maxQtyController,
                headerText: 'Max Qty',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.inventory, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateInteger(value, 'Max Quantity'),
              ),
            ),
            Spacing.w(12.w),
            Expanded(child: _buildDiscountApplicableDropdown()),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.itemDisc1Controller,
                headerText: 'Item Disc 1',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateNumber(value, 'Item Discount 1'),
              ),
            ),
          ],
        ),
        Spacing.h(16.h),

        // Row 6: Item Disc 2, Max Disc %, Max Margin %
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.itemDisc2Controller,
                headerText: 'Item Disc 2',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateNumber(value, 'Item Discount 2'),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.maxDiscController,
                headerText: 'Max Disc %',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.percent, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateNumber(value, 'Max Discount %'),
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.minMarginController,
                headerText: 'Max Margin %',
                hintText: '0',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.trending_up, color: AppColor.primaryColor, size: 20.sp),
                validator: (value) => controller.validateNumber(value, 'Max Margin %'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildItemStatusDropdown() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: AppRadius.all(8.r),
          border: Border.all(color: AppColor.borderColor, width: 1.w),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedItemStatus.value,
          hint: Text(
            'Select Item Status',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'Item Status',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            border: InputBorder.none,
            contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            prefixIcon: Icon(Icons.toggle_on, color: AppColor.primaryColor, size: 20.sp),
          ),
          items: ['Continue', 'Closed'].map((String status) {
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
          onChanged: (value) => controller.selectedItemStatus.value = value ?? 'Continue',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select item status';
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

  Widget _buildCategoryDropdown() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: AppRadius.all(8.r),
          border: Border.all(color: AppColor.borderColor, width: 1.w),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedCategory.value.isEmpty ? null : controller.selectedCategory.value,
          hint: Text(
            'Select Category',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'Category Name',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            border: InputBorder.none,
            contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            prefixIcon: Icon(Icons.category, color: AppColor.primaryColor, size: 20.sp),
          ),
          items: controller.getCategoryOptions().map((String category) {
            return DropdownMenuItem<String>(
              value: category,
              child: Text(
                category,
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 14.sp,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) => controller.selectedCategory.value = value ?? '',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select a category';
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

  Widget _buildCompanyDropdown() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: AppRadius.all(8.r),
          border: Border.all(color: AppColor.borderColor, width: 1.w),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedCompany.value.isEmpty ? null : controller.selectedCompany.value,
          hint: Text(
            'Select Company',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'Company Name',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            border: InputBorder.none,
            contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            prefixIcon: Icon(Icons.business, color: AppColor.primaryColor, size: 20.sp),
          ),
          items: controller.getCompanyOptions().map((String company) {
            return DropdownMenuItem<String>(
              value: company,
              child: Text(
                company,
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 14.sp,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) => controller.selectedCompany.value = value ?? '',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select a company';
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

  Widget _buildHsnDropdown() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: AppRadius.all(8.r),
          border: Border.all(color: AppColor.borderColor, width: 1.w),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedHsn.value.isEmpty ? null : controller.selectedHsn.value,
          hint: Text(
            'Select HSN/SAC',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'HSN / SAC',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            border: InputBorder.none,
            contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            prefixIcon: Icon(Icons.qr_code, color: AppColor.primaryColor, size: 20.sp),
          ),
          items: controller.getHsnOptions().map((String hsn) {
            return DropdownMenuItem<String>(
              value: hsn,
              child: Text(
                hsn,
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 14.sp,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) => controller.selectedHsn.value = value ?? '',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select HSN/SAC';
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
            'Select Tax Slab',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'Tax Slab',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            border: InputBorder.none,
            contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            prefixIcon: Icon(Icons.percent, color: AppColor.primaryColor, size: 20.sp),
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
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (value) => controller.selectedTax.value = value ?? '',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select tax slab';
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

  Widget _buildDiscountApplicableDropdown() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: AppRadius.all(8.r),
          border: Border.all(color: AppColor.borderColor, width: 1.w),
        ),
        child: DropdownButtonFormField<String>(
          value: controller.selectedDiscountApplicable.value,
          hint: Text(
            'Select Discount',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
          ),
          decoration: InputDecoration(
            labelText: 'Discount Applicable',
            labelStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 14.sp,
            ),
            border: InputBorder.none,
            contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            prefixIcon: Icon(Icons.discount, color: AppColor.primaryColor, size: 20.sp),
          ),
          items: ['Yes', 'No'].map((String discount) {
            return DropdownMenuItem<String>(
              value: discount,
              child: Text(
                discount,
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 14.sp,
                ),
              ),
            );
          }).toList(),
          onChanged: (value) => controller.selectedDiscountApplicable.value = value ?? 'No',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please select discount applicable';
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
}
