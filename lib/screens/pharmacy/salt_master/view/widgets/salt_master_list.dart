import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/data_model/salt_master_model.dart';
import 'package:hms/screens/pharmacy/salt_master/controller/salt_master_controller.dart';

class SaltMasterList extends StatelessWidget {
  const SaltMasterList({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SaltMasterController>();

    return Obx(() {
      if (controller.filteredSaltMasterList.isEmpty) {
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
      padding: EdgeInsets.all(32.w),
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
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(50.r),
            ),
            child: Icon(
              Icons.science_outlined,
              size: 48.sp,
              color: AppColor.primaryColor,
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'No Salt Data Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 20.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Add your first salt to get started with salt management',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              'Use the form above to add new salts',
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
    final controller = Get.find<SaltMasterController>();
    
    return Column(
      children: [
        // Search Bar
        _buildSearchBar(),
        SizedBox(height:16.h),
        // Header with count
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: BorderRadius.circular(12.r),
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
                Icons.science,
                color: AppColor.surfaceColor,
                size: 24.sp,
              ),
              SizedBox(width:12.w),
              Text(
                'Salt List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.surfaceColor,
                  fontSize: 18.sp,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColor.surfaceColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  '${controller.filteredSaltMasterList.length}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.surfaceColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height:16.h),
        // List
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.filteredSaltMasterList.length,
          separatorBuilder: (context, index) => SizedBox(height:12.h),
          itemBuilder: (context, index) {
            final salt = controller.filteredSaltMasterList[index];
            return _buildMobileSaltCard(salt, index + 1);
          },
        ),
      ],
    );
  }

  Widget _buildDesktopTable() {
    final controller = Get.find<SaltMasterController>();
    
    return Column(
      children: [
        // Search Bar
        _buildSearchBar(),
        SizedBox(height:16.h),
        // Header with count
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: BorderRadius.circular(12.r),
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
                Icons.science,
                color: AppColor.surfaceColor,
                size: 24.sp,
              ),
              SizedBox(width:12.w),
              Text(
                'Salt List',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.surfaceColor,
                  fontSize: 18.sp,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColor.surfaceColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  '${controller.filteredSaltMasterList.length}',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.surfaceColor,
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height:16.h),
        // Table
        Container(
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
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: MaterialStateProperty.all(AppColor.primaryColor.withOpacity(0.1)),
              columns: [
                DataColumn(
                  label: Text(
                    '#',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'Salt Name',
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
              rows: controller.filteredSaltMasterList.asMap().entries.map((entry) {
                final index = entry.key;
                final salt = entry.value;
                return DataRow(
                  cells: [
                    DataCell(
                      Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: AppColor.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: MyTextTheme.smallBCB.copyWith(
                              color: AppColor.primaryColor,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ),
                    ),
                    DataCell(
                      Row(
                        children: [
                          Container(
                            width: 6.w,
                            height: 6.h,
                            decoration: BoxDecoration(
                              color: AppColor.primaryColor,
                              borderRadius: BorderRadius.circular(3.r),
                            ),
                          ),
                          SizedBox(width:8.w),
                          Expanded(
                            child: Text(
                              salt.saltNameString ?? '',
                              style: MyTextTheme.mediumBCN.copyWith(
                                color: AppColor.textPrimary,
                                fontSize: 14.sp,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    DataCell(
                      IconButton(
                        onPressed: () {
                          controller.editSalt(salt);
                        },
                        icon: Icon(
                          Icons.edit,
                          color: AppColor.primaryColor,
                          size: 20.sp,
                        ),
                        tooltip: 'Edit Salt',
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
    final controller = Get.find<SaltMasterController>();
    
    return Container(
      padding: EdgeInsets.all(16.w),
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
          Text(
            'Search Salts',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height:12.h),
          MyTextField(
            controller: controller.searchController,
            hintText: 'Search by salt name...',
            prefixIcon: Icon(Icons.search, color: AppColor.primaryColor, size: 20.sp),
            suffixIcon: controller.searchController.text.isNotEmpty
                ? IconButton(
                    onPressed: controller.clearSearch,
                    icon: Icon(Icons.clear, color: AppColor.textSecondary, size: 20.sp),
                  )
                : null,
          ),
          if (controller.searchController.text.isNotEmpty) ...[
            SizedBox(height:8.h),
            Text(
              '${controller.filteredSaltMasterList.length} salts found',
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

  Widget _buildMobileSaltCard(SaltMasterData salt, int index) {
    return Container(
      padding: EdgeInsets.all(16.w),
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
      child: Row(
        children: [
          // Index number
          Container(
            width: 32.w,
            height: 32.h,
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16.r),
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
          SizedBox(width:16.w),
          // Content
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 6.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                ),
                SizedBox(width:8.w),
                Expanded(
                  child: Text(
                    salt.saltNameString ?? '',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                      fontSize: 16.sp,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          // Edit button
          IconButton(
            onPressed: () {
              Get.find<SaltMasterController>().editSalt(salt);
            },
            icon: Icon(
              Icons.edit,
              color: AppColor.primaryColor,
              size: 20.sp,
            ),
            tooltip: 'Edit Salt',
          ),
        ],
      ),
    );
  }
}
