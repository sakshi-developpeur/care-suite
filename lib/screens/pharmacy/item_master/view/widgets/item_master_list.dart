import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/item_master_model.dart';
import 'package:hms/screens/pharmacy/item_master/controller/item_master_controller.dart';

class ItemMasterList extends StatelessWidget {
  final ItemMasterController controller;
  const ItemMasterList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.filteredItemMasterList.isEmpty) {
        return _buildEmptyState();
      }
      return LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 600;
          if (isMobile) {
            return _buildMobileList();
          } else {
            return _buildDesktopTable();
          }
        },
      );
    });
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(32.w),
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
          Container(
            padding: AppPaddings.all(24.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(50.r),
            ),
            child: Icon(
              Icons.inventory_2_outlined,
              size: 48.sp,
              color: AppColor.primaryColor,
            ),
          ),
          Spacing.h(24.h),
          Text(
            'No Items Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 20.sp,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add your first item to get started with inventory management',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
          Spacing.h(16.h),
          Container(
            padding: AppPaddings.symmetric(h: 16.w, v: 8.h),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(20.r),
            ),
            child: Text(
              'Use the form above to add new items',
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.primaryColor,
                fontSize: 12.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileList() {
    return Column(
      children: [
        // Search Bar
        _buildSearchBar(),
        Spacing.h(16.h),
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
                Icons.inventory,
                color: AppColor.surfaceColor,
                size: 24.sp,
              ),
              Spacing.w(12.w),
              Text(
                'Items List',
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
                  '${controller.filteredItemMasterList.length}',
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
        // List
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.filteredItemMasterList.length,
          separatorBuilder: (context, index) => Spacing.h(12.h),
          itemBuilder: (context, index) {
            final item = controller.filteredItemMasterList[index];
            return _buildMobileItemCard(item, index + 1);
          },
        ),
      ],
    );
  }

  Widget _buildDesktopTable() {
    return Column(
      children: [
        // Search Bar
        _buildSearchBar(),
        Spacing.h(16.h),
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
                Icons.inventory,
                color: AppColor.surfaceColor,
                size: 24.sp,
              ),
              Spacing.w(12.w),
              Text(
                'Items List',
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
                  '${controller.filteredItemMasterList.length}',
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
        // Table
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
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: MaterialStateProperty.all(AppColor.primaryColor.withOpacity(0.1)),
              columns: [
                DataColumn(
                  label: Text(
                    'Item Name',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Category',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Company',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'MRP',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Purchase Rate',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Action',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ],
              rows: controller.filteredItemMasterList.map((item) {
                return DataRow(
                  cells: [
                    DataCell(
                      Text(
                        item.medicineName ?? '',
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textPrimary,
                          fontSize: 12.sp,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    DataCell(
                      Text(
                        item.categoryName ?? '',
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textPrimary,
                          fontSize: 12.sp,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    DataCell(
                      Text(
                        item.companyName ?? '',
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textPrimary,
                          fontSize: 12.sp,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    DataCell(
                      Text(
                        '₹${item.mrp?.toStringAsFixed(2) ?? '0.00'}',
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textPrimary,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        '₹${item.purchaseRate?.toStringAsFixed(2) ?? '0.00'}',
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textPrimary,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    DataCell(
                      IconButton(
                        onPressed: () {
                          controller.editItem(item);
                        },
                        icon: Icon(
                          Icons.edit,
                          color: AppColor.primaryColor,
                          size: 20.sp,
                        ),
                        tooltip: 'Edit Item',
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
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
            'Search Items',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 16.sp,
            ),
          ),
          Spacing.h(12.h),
          MyTextField(
            controller: controller.searchController,
            hintText: 'Search by item name, category, or company...',
            prefixIcon: Icon(Icons.search, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: controller.searchController.text.isNotEmpty
                ? IconButton(
                    onPressed: controller.clearSearch,
                    icon: Icon(Icons.clear, color: AppColor.textSecondary, size: 20.sp),
                  )
                : null,
          ),
          if (controller.searchController.text.isNotEmpty) ...[
            Spacing.h(8.h),
            Text(
              '${controller.filteredItemMasterList.length} items found',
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

  Widget _buildMobileItemCard(ItemMasterData item, int index) {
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
      child: Row(
        children: [
          // Index number
          Container(
            width: 32.w,
            height: 32.h,
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(16.r),
            ),
            child: Center(
              child: Text(
                '$index',
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.primaryColor,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ),
          Spacing.w(16.w),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Item name with bullet point
                Row(
                  children: [
                    Container(
                      width: 6.w,
                      height: 6.h,
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor,
                        borderRadius: AppRadius.all(3.r),
                      ),
                    ),
                    Spacing.w(8.w),
                    Expanded(
                      child: Text(
                        item.medicineName ?? '',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                          fontSize: 16.sp,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                Spacing.h(8.h),
                // Details in a more compact format
                _buildCompactDetailRow('Category', item.categoryName ?? ''),
                _buildCompactDetailRow('Company', item.companyName ?? ''),
                _buildCompactDetailRow('MRP', '₹${item.mrp?.toStringAsFixed(2) ?? '0.00'}'),
                _buildCompactDetailRow('Rate', '₹${item.purchaseRate?.toStringAsFixed(2) ?? '0.00'}'),
                _buildCompactDetailRow('Rack', item.rackNoString ?? ''),
                Spacing.h(8.h),
                // Edit button
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () {
                        controller.editItem(item);
                      },
                      icon: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                      tooltip: 'Edit Item',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildCompactDetailRow(String label, String value) {
    return Padding(
      padding: AppPaddings.only(bottom: 2.h),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: MyTextTheme.smallBCB.copyWith(
              color: AppColor.textSecondary,
              fontSize: 11.sp,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textPrimary,
                fontSize: 11.sp,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

}
