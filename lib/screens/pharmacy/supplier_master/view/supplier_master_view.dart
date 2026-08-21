import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/supplier_model.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';
import '../controller/supplier_master_controller.dart';

class SupplierMasterView extends BasePage<SupplierMasterController> {
  const SupplierMasterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      appBar: _buildAppBar(),
      body: Obx(() => controller.isLoading
          ? _buildLoadingView()
          : _buildMainContent(context)),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text(
        'Supplier Master',
        style: MyTextTheme.largeBCB.copyWith(color: AppColor.surfaceColor),
      ),
      backgroundColor: AppColor.primaryColor,
      foregroundColor: AppColor.surfaceColor,
      elevation: 0,
      actions: [
        IconButton(
          onPressed: controller.refreshData,
          icon: const Icon(Icons.refresh),
        ),
      ],
    );
  }

  Widget _buildLoadingView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/Heartbeat Lottie Animation.json',
            width: 200.w,
            height: 200.h,
          ),
          Spacing.h(16),
          Text(
            'Loading supplier data...',
            style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return SingleChildScrollView(
      padding: AppPaddings.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAddSupplierForm(context),
          Spacing.h(24),
          _buildSearchSection(),
          Spacing.h(16),
          _buildSupplierList(),
        ],
      ),
    );
  }


  Widget _buildAddSupplierForm(BuildContext context) {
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
            Text(
              'Add New Supplier',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 16.sp,
              ),
            ),
            Spacing.h(16.h),
            
            // Responsive form fields
            _buildResponsiveFormFields(context),
            
            Spacing.h(20.h),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveFormFields(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Use single column for screens smaller than 600px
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
        // Supplier Name
        MyTextField(
          controller: controller.supplierNameController,
          headerText: 'Supplier Name',
          hintText: 'Enter supplier name',
          prefixIcon: Icon(Icons.person, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateSupplierName,
        ),
        Spacing.h(12.h),
        
        // Address
        MyTextField(
          controller: controller.addressController,
          headerText: 'Address',
          hintText: 'Enter address',
          prefixIcon: Icon(Icons.location_on, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateAddress,
        ),
        Spacing.h(12.h),
        
        // Phone No.
        MyTextField(
          controller: controller.phoneNoController,
          headerText: 'Phone No.',
          hintText: 'Enter phone number',
          prefixIcon: Icon(Icons.phone, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validatePhoneNo,
        ),
        Spacing.h(12.h),
        
        // Pin Code
        MyTextField(
          controller: controller.pinCodeController,
          headerText: 'Pin Code',
          hintText: 'Enter pin code',
          prefixIcon: Icon(Icons.pin_drop, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validatePinCode,
        ),
        Spacing.h(12.h),
        
        // State
        _buildDropdownField(
          'State',
          controller.selectedState.value,
          controller.states,
          (value) => controller.selectedState.value = value!,
          Icons.location_city,
        ),
        Spacing.h(12.h),
        
        // City
        MyTextField(
          controller: controller.cityController,
          headerText: 'City',
          hintText: 'Enter city',
          prefixIcon: Icon(Icons.location_city, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateCity,
        ),
        Spacing.h(12.h),
        
        // Open Balance
        MyTextField(
          controller: controller.openBalanceController,
          headerText: 'Open Balance',
          hintText: '0',
          prefixIcon: Icon(Icons.account_balance_wallet, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateOpenBalance,
        ),
        Spacing.h(12.h),
        
        // Date
        GestureDetector(
          onTap: () => _selectDate(context, controller.dateController),
          child: MyTextField(
            controller: controller.dateController,
            headerText: 'Date',
            hintText: 'yyyy-mm-dd',
            prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
            validator: controller.validateDate,
            suffixIcon: Icon(Icons.calendar_today, color: AppColor.textSecondary, size: 20.sp),
            enabled: false, // Make it read-only to show it's a date picker
          ),
        ),
        Spacing.h(12.h),
        
        // GSTIN No.
        MyTextField(
          controller: controller.gstINController,
          headerText: 'GSTIN No.',
          hintText: 'Enter GSTIN',
          prefixIcon: Icon(Icons.receipt, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateGstIN,
        ),
        Spacing.h(12.h),
        
        // Payment Method
        _buildDropdownField(
          'Payment Method',
          controller.selectedPaymentMethod.value,
          controller.paymentMethods,
          (value) => controller.selectedPaymentMethod.value = value!,
          Icons.payment,
        ),
        Spacing.h(12.h),
        
        // A/C No.
        MyTextField(
          controller: controller.accountNoController,
          headerText: 'A/C No.',
          hintText: 'Enter account number',
          prefixIcon: Icon(Icons.account_balance, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateAccountNo,
        ),
        Spacing.h(12.h),
        
        // IFSC Code
        MyTextField(
          controller: controller.ifscCodeController,
          headerText: 'IFSC Code',
          hintText: 'Enter IFSC code',
          prefixIcon: Icon(Icons.code, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateIfscCode,
        ),
        Spacing.h(12.h),
        
        // Bank Name
        MyTextField(
          controller: controller.bankNameController,
          headerText: 'Bank Name',
          hintText: 'Enter bank name',
          prefixIcon: Icon(Icons.account_balance, color: AppColor.primaryColor, size: 20.sp),
          validator: controller.validateBankName,
        ),
        Spacing.h(12.h),
        
        // Supplier Type
        _buildDropdownField(
          'Supplier Type',
          controller.selectedSupplierType.value,
          controller.supplierTypes,
          (value) => controller.selectedSupplierType.value = value!,
          Icons.category,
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
                controller: controller.supplierNameController,
                headerText: 'Supplier Name',
                hintText: 'Enter supplier name',
                prefixIcon: Icon(Icons.person, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateSupplierName,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.addressController,
                headerText: 'Address',
                hintText: 'Enter address',
                prefixIcon: Icon(Icons.location_on, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateAddress,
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
                controller: controller.phoneNoController,
                headerText: 'Phone No.',
                hintText: 'Enter phone number',
                prefixIcon: Icon(Icons.phone, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validatePhoneNo,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.pinCodeController,
                headerText: 'Pin Code',
                hintText: 'Enter pin code',
                prefixIcon: Icon(Icons.pin_drop, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validatePinCode,
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Third row
        Row(
          children: [
            Expanded(
              child: _buildDropdownField(
                'State',
                controller.selectedState.value,
                controller.states,
                (value) => controller.selectedState.value = value!,
                Icons.location_city,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.cityController,
                headerText: 'City',
                hintText: 'Enter city',
                prefixIcon: Icon(Icons.location_city, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateCity,
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Fourth row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.openBalanceController,
                headerText: 'Open Balance',
                hintText: '0',
                prefixIcon: Icon(Icons.account_balance_wallet, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateOpenBalance,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: GestureDetector(
                onTap: () => _selectDate(context, controller.dateController),
                child: MyTextField(
                  controller: controller.dateController,
                  headerText: 'Date',
                  hintText: 'yyyy-mm-dd',
                  prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
                  validator: controller.validateDate,
                  suffixIcon: Icon(Icons.calendar_today, color: AppColor.textSecondary, size: 20.sp),
                  enabled: false, // Make it read-only to show it's a date picker
                ),
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Fifth row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.gstINController,
                headerText: 'GSTIN No.',
                hintText: 'Enter GSTIN',
                prefixIcon: Icon(Icons.receipt, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateGstIN,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: _buildDropdownField(
                'Payment Method',
                controller.selectedPaymentMethod.value,
                controller.paymentMethods,
                (value) => controller.selectedPaymentMethod.value = value!,
                Icons.payment,
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Sixth row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.accountNoController,
                headerText: 'A/C No.',
                hintText: 'Enter account number',
                prefixIcon: Icon(Icons.account_balance, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateAccountNo,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: MyTextField(
                controller: controller.ifscCodeController,
                headerText: 'IFSC Code',
                hintText: 'Enter IFSC code',
                prefixIcon: Icon(Icons.code, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateIfscCode,
              ),
            ),
          ],
        ),
        Spacing.h(16.h),
        
        // Seventh row
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.bankNameController,
                headerText: 'Bank Name',
                hintText: 'Enter bank name',
                prefixIcon: Icon(Icons.account_balance, color: AppColor.primaryColor, size: 20.sp),
                validator: controller.validateBankName,
              ),
            ),
            Spacing.w(12.w),
            Expanded(
              child: _buildDropdownField(
                'Supplier Type',
                controller.selectedSupplierType.value,
                controller.supplierTypes,
                (value) => controller.selectedSupplierType.value = value!,
                Icons.category,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Obx(() => Column(
            children: [
              if (controller.isEditMode.value) ...[
                SizedBox(
                  width: double.infinity,
                  child: MyElevatedButton(
                    text: 'Cancel',
                    onPressed: controller.cancelEdit,
                    backgroundColor: AppColor.textSecondary,
                    textColor: AppColor.surfaceColor,
                    icon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 20.sp),
                  ),
                ),
                Spacing.h(12.h),
              ] else ...[
                SizedBox(
                  width: double.infinity,
                  child: MyElevatedButton(
                    text: 'Refresh',
                    onPressed: controller.refreshData,
                    backgroundColor: AppColor.textSecondary,
                    textColor: AppColor.surfaceColor,
                    icon: Icon(Icons.refresh, color: AppColor.surfaceColor, size: 20.sp),
                  ),
                ),
                Spacing.h(12.h),
              ],
              SizedBox(
                width: double.infinity,
                child: MyElevatedButton(
                  text: controller.isEditMode.value ? 'Update' : 'Save',
                  onPressed: controller.saveSupplierData,
                  backgroundColor: AppColor.successColor,
                  textColor: AppColor.surfaceColor,
                  icon: Icon(
                    controller.isEditMode.value ? Icons.update : Icons.save, 
                    color: AppColor.surfaceColor, 
                    size: 20.sp
                  ),
                ),
              ),
            ],
          ));
        } else {
          return Obx(() => Row(
            children: [
              if (controller.isEditMode.value) ...[
                Expanded(
                  child: MyElevatedButton(
                    text: 'Cancel',
                    onPressed: controller.cancelEdit,
                    backgroundColor: AppColor.textSecondary,
                    textColor: AppColor.surfaceColor,
                    icon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 20.sp),
                  ),
                ),
                Spacing.w(12.w),
              ] else ...[
                Expanded(
                  child: MyElevatedButton(
                    text: 'Refresh',
                    onPressed: controller.refreshData,
                    backgroundColor: AppColor.textSecondary,
                    textColor: AppColor.surfaceColor,
                    icon: Icon(Icons.refresh, color: AppColor.surfaceColor, size: 20.sp),
                  ),
                ),
                Spacing.w(12.w),
              ],
              Expanded(
                child: MyElevatedButton(
                  text: controller.isEditMode.value ? 'Update' : 'Save',
                  onPressed: controller.saveSupplierData,
                  backgroundColor: AppColor.successColor,
                  textColor: AppColor.surfaceColor,
                  icon: Icon(
                    controller.isEditMode.value ? Icons.update : Icons.save, 
                    color: AppColor.surfaceColor, 
                    size: 20.sp
                  ),
                ),
              ),
            ],
          ));
        }
      },
    );
  }

  Widget _buildDropdownField(
    String label,
    String value,
    List<String> items,
    Function(String?) onChanged,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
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
          child: DropdownButtonFormField<String>(
            value: value.isEmpty ? null : value,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: AppColor.primaryColor, size: 20.sp),
              hintText: 'Select $label',
              hintStyle: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
                fontSize: 14.sp,
              ),
              border: InputBorder.none,
              contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
            ),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: onChanged,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select $label';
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
      ],
    );
  }

  Widget _buildSearchSection() {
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
          Text(
            'Search Suppliers',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 16.sp,
            ),
          ),
          Spacing.h(12.h),
          MyTextField(
            controller: controller.searchController,
            hintText: 'Search by name, state, city, type, or phone...',
            prefixIcon: Icon(Icons.search, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: controller.searchQuery.isNotEmpty
                ? IconButton(
                    onPressed: controller.clearSearch,
                    icon: Icon(Icons.clear, color: AppColor.textSecondary, size: 20.sp),
                  )
                : null,
          ),
          if (controller.searchQuery.isNotEmpty) ...[
            Spacing.h(8.h),
            Text(
              '${controller.filteredSupplierList.length} suppliers found',
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textSecondary,
                fontSize: 12.sp,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSupplierList() {
    if (controller.filteredSupplierList.isEmpty) {
      return _buildEmptyState();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return _buildMobileSupplierList();
        } else {
          return _buildDesktopSupplierList();
        }
      },
    );
  }

  Widget _buildMobileSupplierList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with count
        Container(
          padding: AppPaddings.all(16.w),
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: AppRadius.all(12.r),
            boxShadow: [
              BoxShadow(
                color: AppColor.primaryColor.withOpacity(0.3),
                blurRadius: 8.r,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                Icons.people,
                color: AppColor.surfaceColor,
                size: 24.sp,
              ),
              Spacing.w(12.w),
              Text(
                'Suppliers List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.surfaceColor,
                  fontSize: 18.sp,
                ),
              ),
              const Spacer(),
              Container(
                padding: AppPaddings.symmetric(h: 12.w, v: 6.h),
                decoration: BoxDecoration(
                  color: AppColor.surfaceColor.withOpacity(0.2),
                  borderRadius: AppRadius.all(20.r),
                ),
                child: Text(
                  '${controller.filteredSupplierList.length}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.surfaceColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        Spacing.h(16.h),
        // Supplier cards
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.filteredSupplierList.length,
          separatorBuilder: (context, index) => Spacing.h(12.h),
          itemBuilder: (context, index) {
            final supplier = controller.filteredSupplierList[index];
            return _buildEnhancedMobileSupplierItem(supplier, index + 1);
          },
        ),
      ],
    );
  }

  Widget _buildDesktopSupplierList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Enhanced header
        Container(
          padding: AppPaddings.all(20.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColor.primaryColor,
                AppColor.primaryColor.withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: AppRadius.all(12.r),
            boxShadow: [
              BoxShadow(
                color: AppColor.primaryColor.withOpacity(0.3),
                blurRadius: 12.r,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                Icons.people,
                color: AppColor.surfaceColor,
                size: 28.sp,
              ),
              Spacing.w(16.w),
              Text(
                'Suppliers List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.surfaceColor,
                  fontSize: 20.sp,
                ),
              ),
              const Spacer(),
              Container(
                padding: AppPaddings.symmetric(h: 16.w, v: 8.h),
                decoration: BoxDecoration(
                  color: AppColor.surfaceColor.withOpacity(0.2),
                  borderRadius: AppRadius.all(25.r),
                ),
                child: Text(
                  '${controller.filteredSupplierList.length} suppliers',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.surfaceColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        Spacing.h(16.h),
        // Enhanced table
        Container(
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
              // Table header
              Container(
                padding: AppPaddings.all(16.w),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.05),
                  borderRadius: AppRadius.only(topLeft: 12.r, topRight: 12.r),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40.w,
                      child: Text(
                        '#',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Spacing.w(16.w),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Supplier Name',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'State',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'City',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Type',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'Phone',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.primaryColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Table rows
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.filteredSupplierList.length,
                separatorBuilder: (context, index) => Divider(
                  color: AppColor.dividerColor.withOpacity(0.3),
                  height: 1.h,
                  indent: 16.w,
                  endIndent: 16.w,
                ),
                itemBuilder: (context, index) {
                  final supplier = controller.filteredSupplierList[index];
                  return _buildEnhancedSupplierItem(supplier, index + 1);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEnhancedMobileSupplierItem(SupplierData supplier, int index) {
    return Container(
      padding: AppPaddings.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(
          color: AppColor.primaryColor.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.05),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row with name and index
          Row(
            children: [
              Container(
                width: 32.w,
                height: 32.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.primaryColor,
                      AppColor.primaryColor.withOpacity(0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: AppRadius.all(16.r),
                ),
                child: Center(
                  child: Text(
                    '$index',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.surfaceColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      supplier.supplierName ?? '',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontSize: 16.sp,
                      ),
                    ),
                    Spacing.h(2.h),
                    Container(
                      padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
                      decoration: BoxDecoration(
                        color: _getSupplierTypeColor(supplier.supplierType ?? '').withOpacity(0.1),
                        borderRadius: AppRadius.all(8.r),
                      ),
                      child: Text(
                        supplier.supplierType ?? '',
                        style: MyTextTheme.smallBCN.copyWith(
                          color: _getSupplierTypeColor(supplier.supplierType ?? ''),
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Spacing.h(16.h),
          // Details grid
          Row(
            children: [
              Expanded(
                child: _buildEnhancedMobileSupplierDetail(
                  Icons.location_on,
                  'State',
                  supplier.state ?? '',
                  AppColor.infoColor,
                ),
              ),
              Spacing.w(12.w),
              Expanded(
                child: _buildEnhancedMobileSupplierDetail(
                  Icons.location_city,
                  'City',
                  supplier.city ?? '',
                  AppColor.successColor,
                ),
              ),
            ],
          ),
          Spacing.h(12.h),
          _buildEnhancedMobileSupplierDetail(
            Icons.phone,
            'Phone',
            supplier.phoneNo ?? '',
            AppColor.warningColor,
          ),
          Spacing.h(12.h),
          // Edit button
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () {
                  controller.editSupplier(supplier);
                },
                icon: Icon(
                  Icons.edit,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                tooltip: 'Edit Supplier',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getSupplierTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'whole':
        return AppColor.successColor;
      case 'retailer':
        return AppColor.infoColor;
      default:
        return AppColor.primaryColor;
    }
  }

  Widget _buildEnhancedMobileSupplierDetail(IconData icon, String label, String value, Color color) {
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
                size: 16.sp,
              ),
              Spacing.w(6.w),
              Text(
                label,
                style: MyTextTheme.smallBCN.copyWith(
                  color: color,
                  fontSize: 11.sp,
                ),
              ),
            ],
          ),
          Spacing.h(4.h),
          Text(
            value,
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textPrimary,
              fontSize: 13.sp,
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildEnhancedSupplierItem(SupplierData supplier, int index) {
    return Container(
      padding: AppPaddings.all(16.w),
      child: Row(
        children: [
          Container(
            width: 40.w,
            child: Container(
              width: 28.w,
              height: 28.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColor.primaryColor,
                    AppColor.primaryColor.withOpacity(0.7),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: AppRadius.all(14.r),
              ),
              child: Center(
                child: Text(
                  '$index',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.surfaceColor,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ),
          ),
          Spacing.w(16.w),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  supplier.supplierName ?? '',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                    fontSize: 14.sp,
                  ),
                ),
                Spacing.h(2.h),
                Container(
                  padding: AppPaddings.symmetric(h: 6.w, v: 2.h),
                  decoration: BoxDecoration(
                    color: _getSupplierTypeColor(supplier.supplierType ?? '').withOpacity(0.1),
                    borderRadius: AppRadius.all(6.r),
                  ),
                  child: Text(
                    supplier.supplierType ?? '',
                    style: MyTextTheme.smallBCN.copyWith(
                      color: _getSupplierTypeColor(supplier.supplierType ?? ''),
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Icon(
                  Icons.location_on,
                  color: AppColor.infoColor,
                  size: 14.sp,
                ),
                Spacing.w(4.w),
                Expanded(
                  child: Text(
                    supplier.state ?? '',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Icon(
                  Icons.location_city,
                  color: AppColor.successColor,
                  size: 14.sp,
                ),
                Spacing.w(4.w),
                Expanded(
                  child: Text(
                    supplier.city ?? '',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: AppPaddings.symmetric(h: 8.w, v: 4.h),
              decoration: BoxDecoration(
                color: _getSupplierTypeColor(supplier.supplierType ?? '').withOpacity(0.1),
                borderRadius: AppRadius.all(8.r),
              ),
              child: Text(
                supplier.supplierType ?? '',
                style: MyTextTheme.smallBCN.copyWith(
                  color: _getSupplierTypeColor(supplier.supplierType ?? ''),
                  fontSize: 12.sp,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Icon(
                  Icons.phone,
                  color: AppColor.warningColor,
                  size: 14.sp,
                ),
                Spacing.w(4.w),
                Expanded(
                  child: Text(
                    supplier.phoneNo ?? '',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Spacing.w(16.w),
          IconButton(
            onPressed: () {
              controller.editSupplier(supplier);
            },
            icon: Icon(
              Icons.edit,
              color: AppColor.primaryColor,
              size: 20.sp,
            ),
            tooltip: 'Edit Supplier',
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(60.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16.r),
        border: Border.all(
          color: AppColor.primaryColor.withOpacity(0.1),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 12.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: AppPaddings.all(24.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(50.r),
            ),
            child: Icon(
              Icons.people_outlined,
              size: 48.sp,
              color: AppColor.primaryColor,
            ),
          ),
          Spacing.h(24.h),
          Text(
            controller.searchQuery.isNotEmpty
                ? 'No suppliers found'
                : 'No suppliers available',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 18.sp,
            ),
          ),
          Spacing.h(12.h),
          Text(
            controller.searchQuery.isNotEmpty
                ? 'Try adjusting your search terms or clear the search to see all suppliers'
                : 'Add your first supplier using the form above to get started',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
          if (controller.searchQuery.isNotEmpty) ...[
            Spacing.h(20.h),
            MyElevatedButton(
              text: 'Clear Search',
              onPressed: controller.clearSearch,
              backgroundColor: AppColor.primaryColor,
              textColor: AppColor.surfaceColor,
              icon: Icon(Icons.clear, color: AppColor.surfaceColor, size: 20.sp),
            ),
          ],
        ],
      ),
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
