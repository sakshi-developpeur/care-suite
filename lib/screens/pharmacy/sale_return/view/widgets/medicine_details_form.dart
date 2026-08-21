import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/screens/pharmacy/sale_return/controller/sale_return_controller.dart';

class MedicineDetailsForm extends StatelessWidget {
  final SaleReturnController controller;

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
            Text(
              'Medicine Details',
              style: MyTextTheme.largeBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 18.sp,
              ),
            ),
            Spacing.h(16.h),
            
            // Medicine Name and Batch Number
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
                    prefixIcon: Icon(Icons.inventory, color: AppColor.primaryColor, size: 20.sp),
                    validator: controller.validateBatchNo,
                  ),
                ),
              ],
            ),
            Spacing.h(16.h),
            
            // Expiry Date and Return Status
            Row(
              children: [
                Expanded(
                  child: MyTextField(
                    controller: controller.expiryDateController,
                    headerText: 'Expiry Date',
                    hintText: 'yyyy-mm-dd',
                    prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryColor, size: 20.sp),
                    readOnly: true,
                    onTap: () => controller.selectDate(context, controller.expiryDateController),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Expiry date is required';
                      }
                      return null;
                    },
                  ),
                ),
                Spacing.w(12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Return Status',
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
                          value: controller.selectedReturnStatus.value,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.assignment_return, color: AppColor.primaryColor, size: 20.sp),
                            hintText: 'Select Status',
                            hintStyle: MyTextTheme.mediumBCN.copyWith(
                              color: AppColor.textSecondary,
                              fontSize: 14.sp,
                            ),
                            border: InputBorder.none,
                            contentPadding: AppPaddings.symmetric(h: 12.w, v: 16.h),
                          ),
                          items: controller.returnStatuses.map((String status) {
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
                          onChanged: (value) {
                            controller.selectedReturnStatus.value = value ?? 'Damaged';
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
                  ),
                ),
              ],
            ),
            Spacing.h(16.h),
            
            // Quantity, Packet/Pcs, and Rate
            Row(
              children: [
                Expanded(
                  child: MyTextField(
                    controller: controller.quantityController,
                    headerText: 'Quantity',
                    hintText: '0',
                    prefixIcon: Icon(Icons.numbers, color: AppColor.primaryColor, size: 20.sp),
                    keyboardType: TextInputType.number,
                    onChanged: (_) => controller.calculateItemAmounts(),
                    validator: controller.validateQuantity,
                  ),
                ),
                Spacing.w(12.w),
                Expanded(
                  child: MyTextField(
                    controller: controller.packetOrPcsController,
                    headerText: 'Packet/Pcs',
                    hintText: '0',
                    prefixIcon: Icon(Icons.inventory_2, color: AppColor.primaryColor, size: 20.sp),
                    keyboardType: TextInputType.number,
                    onChanged: (_) => controller.calculateItemAmounts(),
                  ),
                ),
                Spacing.w(12.w),
                Expanded(
                  child: MyTextField(
                    controller: controller.rateController,
                    headerText: 'Rate',
                    hintText: '0',
                    prefixIcon: Icon(Icons.attach_money, color: AppColor.primaryColor, size: 20.sp),
                    keyboardType: TextInputType.number,
                    onChanged: (_) => controller.calculateItemAmounts(),
                    validator: controller.validateRate,
                  ),
                ),
              ],
            ),
            Spacing.h(16.h),
            
            // Item Amount Display
            Obx(() => Container(
              padding: AppPaddings.all(12.w),
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withOpacity(0.1),
                borderRadius: AppRadius.all(8.r),
                border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Item Amount:',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontSize: 14.sp,
                    ),
                  ),
                  Text(
                    '₹${controller.itemAmount.value.toStringAsFixed(2)}',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )),
            Spacing.h(16.h),
            
            // Add Item Button
            Align(
              alignment: Alignment.centerRight,
              child: MyElevatedButton(
                text: 'Add Item',
                onPressed: controller.addMedicineItem,
                backgroundColor: AppColor.successColor,
                textColor: AppColor.surfaceColor,
                icon: Icon(Icons.add, color: AppColor.surfaceColor, size: 20.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
