import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/screens/pharmacy/opening_stock/controller/opening_stock_controller.dart';

class OpeningStockForm extends StatelessWidget {
  const OpeningStockForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OpeningStockController>();

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(12.r),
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
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.inventory,
                  color: AppColor.primaryColor,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Add Opening Stock',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 20.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Form Fields
          LayoutBuilder(
            builder: (context, constraints) {
              bool isMobile = constraints.maxWidth < 600;
              
              if (isMobile) {
                return _buildMobileForm(controller);
              } else {
                return _buildDesktopForm(controller);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMobileForm(OpeningStockController controller) {
    return Column(
      children: [
        // Row 1: Date, Company Name, Item Name
        GestureDetector(
          onTap: () => controller.selectDate(Get.context!, controller.dateController),
          child: MyTextField(
            controller: controller.dateController,
            headerText: 'Date',
            hintText: 'yyyy-mm-dd',
            prefixIcon: Icon(
              Icons.calendar_today,
              color: AppColor.primaryColor,
              size: 20.sp,
            ),
            suffixIcon: Icon(
              Icons.calendar_today,
              color: AppColor.textSecondary,
              size: 20.sp,
            ),
            enabled: false, // Make it read-only to show it's a date picker
          ),
        ),
        SizedBox(height: 12.h),
        
        Obx(() => _buildDropdownField(
          'Company Name',
          controller.selectedCompany.value,
          controller.companyList.map((c) => c.companyName ?? '').toList(),
          (value) => controller.selectedCompany.value = value!,
          Icons.business,
        )),
        SizedBox(height: 12.h),
        
        Obx(() => _buildDropdownField(
          'Item Name',
          controller.selectedItem.value,
          controller.itemList.map((i) => i.medicineName ?? '').toList(),
          (value) => controller.selectedItem.value = value!,
          Icons.medication,
        )),
        SizedBox(height: 12.h),
        
        // Row 2: Batch No., Expiry Date, Quantity
        MyTextField(
          controller: controller.batchNoController,
          headerText: 'Batch No.',
          hintText: 'Enter batch number',
          prefixIcon: Icon(
            Icons.qr_code,
            color: AppColor.primaryColor,
            size: 20.sp,
          ),
        ),
        SizedBox(height: 12.h),
        
        GestureDetector(
          onTap: () => controller.selectDate(Get.context!, controller.expiryDateController),
          child: MyTextField(
            controller: controller.expiryDateController,
            headerText: 'Expiry Date',
            hintText: 'yyyy-mm-dd',
            prefixIcon: Icon(
              Icons.calendar_today,
              color: AppColor.primaryColor,
              size: 20.sp,
            ),
            suffixIcon: Icon(
              Icons.calendar_today,
              color: AppColor.textSecondary,
              size: 20.sp,
            ),
            enabled: false, // Make it read-only to show it's a date picker
          ),
        ),
        SizedBox(height: 12.h),
        
        MyTextField(
          controller: controller.quantityController,
          headerText: 'Quantity',
          hintText: '0',
          prefixIcon: Icon(
            Icons.inventory_2,
            color: AppColor.primaryColor,
            size: 20.sp,
          ),
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 12.h),
        
        // Row 3: Quantity Pcs, MRP, Purchase Rate
        MyTextField(
          controller: controller.quantityPcsController,
          headerText: 'Quantity Pcs',
          hintText: '0',
          prefixIcon: Icon(
            Icons.inventory,
            color: AppColor.primaryColor,
            size: 20.sp,
          ),
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 12.h),
        
        MyTextField(
          controller: controller.mrpController,
          headerText: 'MRP',
          hintText: '0',
          prefixIcon: Icon(
            Icons.currency_rupee,
            color: AppColor.primaryColor,
            size: 20.sp,
          ),
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 12.h),
        
        MyTextField(
          controller: controller.purchaseRateController,
          headerText: 'Purchase Rate',
          hintText: '0',
          prefixIcon: Icon(
            Icons.currency_rupee,
            color: AppColor.primaryColor,
            size: 20.sp,
          ),
          keyboardType: TextInputType.number,
        ),
        SizedBox(height: 20.h),
        
        // Buttons
        Row(
          children: [
            Expanded(
              child: MyButton(
                title: 'Refresh',
                onPress: controller.refreshData,
                color: AppColor.textSecondary,
                textColor: AppColor.surfaceColor,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Obx(() => MyButton(
                title: controller.isSaving.value ? 'Saving...' : 'Save',
                onPress: controller.isSaving.value ? null : controller.saveOpeningStock,
                color: AppColor.successColor,
                textColor: AppColor.surfaceColor,
              )),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopForm(OpeningStockController controller) {
    return Column(
      children: [
        // Row 1: Date, Company Name, Item Name
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => controller.selectDate(Get.context!, controller.dateController),
                child: MyTextField(
                  controller: controller.dateController,
                  headerText: 'Date',
                  hintText: 'yyyy-mm-dd',
                  prefixIcon: Icon(
                    Icons.calendar_today,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  suffixIcon: Icon(
                    Icons.calendar_today,
                    color: AppColor.textSecondary,
                    size: 20.sp,
                  ),
                  enabled: false, // Make it read-only to show it's a date picker
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Obx(() => _buildDropdownField(
                'Company Name',
                controller.selectedCompany.value,
                controller.companyList.map((c) => c.companyName ?? '').toList(),
                (value) => controller.selectedCompany.value = value!,
                Icons.business,
              )),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Obx(() => _buildDropdownField(
                'Item Name',
                controller.selectedItem.value,
                controller.itemList.map((i) => i.medicineName ?? '').toList(),
                (value) => controller.selectedItem.value = value!,
                Icons.medication,
              )),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        
        // Row 2: Batch No., Expiry Date, Quantity
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.batchNoController,
                headerText: 'Batch No.',
                hintText: 'Enter batch number',
                prefixIcon: Icon(
                  Icons.qr_code,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: GestureDetector(
                onTap: () => controller.selectDate(Get.context!, controller.expiryDateController),
                child: MyTextField(
                  controller: controller.expiryDateController,
                  headerText: 'Expiry Date',
                  hintText: 'yyyy-mm-dd',
                  prefixIcon: Icon(
                    Icons.calendar_today,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  suffixIcon: Icon(
                    Icons.calendar_today,
                    color: AppColor.textSecondary,
                    size: 20.sp,
                  ),
                  enabled: false, // Make it read-only to show it's a date picker
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: MyTextField(
                controller: controller.quantityController,
                headerText: 'Quantity',
                hintText: '0',
                prefixIcon: Icon(
                  Icons.inventory_2,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        
        // Row 3: Quantity Pcs, MRP, Purchase Rate
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.quantityPcsController,
                headerText: 'Quantity Pcs',
                hintText: '0',
                prefixIcon: Icon(
                  Icons.inventory,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: MyTextField(
                controller: controller.mrpController,
                headerText: 'MRP',
                hintText: '0',
                prefixIcon: Icon(
                  Icons.currency_rupee,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: MyTextField(
                controller: controller.purchaseRateController,
                headerText: 'Purchase Rate',
                hintText: '0',
                prefixIcon: Icon(
                  Icons.currency_rupee,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        SizedBox(height: 20.h),
        
        // Buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            MyButton(
              title: 'Refresh',
              onPress: controller.refreshData,
              color: AppColor.textSecondary,
              textColor: AppColor.surfaceColor,
            ),
            SizedBox(width: 12.w),
            Obx(() => MyButton(
              title: controller.isSaving.value ? 'Saving...' : 'Save',
              onPress: controller.isSaving.value ? null : controller.saveOpeningStock,
              color: AppColor.successColor,
              textColor: AppColor.surfaceColor,
            )),
          ],
        ),
      ],
    );
  }

  Widget _buildDropdownField(
    String label,
    String selectedValue,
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
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: AppColor.cardColor,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: AppColor.borderColor),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedValue.isEmpty ? null : selectedValue,
              hint: Text(
                'Select ${label.toLowerCase()}',
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textSecondary,
                  fontSize: 14.sp,
                ),
              ),
              icon: Icon(
                Icons.arrow_drop_down,
                color: AppColor.textSecondary,
                size: 20.sp,
              ),
              isExpanded: true,
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
