import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hms/app_manager/loading_widget.dart';
import 'package:hms/app_manager/my_appbar.dart';
import 'package:hms/app_manager/no_data_found_widget.dart';
import 'package:hms/app_manager/svg_assets.dart';
import 'package:hms/app_manager/utils/constant.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/routes/app_routes.dart';
import 'package:hms/screens/receptionist_role/ipd_registration/controller/ipd_controller.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/data_model/ipd_model.dart';
import 'package:hms/screens/receptionist_role/ipd_registration/widgets/ipd_bottom_sheet.dart';

class IpdView extends BasePage<IpdController> {
  const IpdView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      appBar: MyAppbar(
        title: 'IPD Registration',

        action: [
          IconButton(
            onPressed: () => controller.refreshData(),
            icon: const Icon(Icons.refresh, color: AppColor.surfaceColor),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: Text(
          'Create IPD Registration',
          style: MyTextTheme.smallBCB.copyWith(color: AppColor.surfaceColor),
        ),
        onPressed: () async {
          final result = await Get.toNamed(AppRoutes.createIpdRegistration);
          if (result == true) {
            controller.refreshData();
          }
        },
        icon: const Icon(Icons.person_add, color: AppColor.surfaceColor),
      ),
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            padding: AppPaddings.all(16),
            color: AppColor.surfaceColor,
            child: Column(
              children: [
                // Search Field
                MyTextField(
                  hintText: 'Search by name, IPD no, mobile, doctor...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColor.textTertiary,
                  ),
                  onChanged: (value) => controller.searchIpd(value ?? ''),
                  borderRadius: AppRadius.all(12),
                  filled: true,
                  filledColor: AppColor.cardColor,
                ),
                Spacing.h(12),
                // Filter Chips
                SizedBox(
                  height: 40.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.filterOptions.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: AppPaddings.only(right: 8),
                        child: Obx(
                          () => FilterChip(
                            label: Text(
                              controller.filterOptions[index],
                              style: MyTextTheme.smallBCB.copyWith(
                                color:
                                    controller.selectedFilter.value ==
                                        controller.filterOptions[index]
                                    ? AppColor.surfaceColor
                                    : AppColor.textSecondary,
                              ),
                            ),
                            selected:
                                controller.selectedFilter.value ==
                                controller.filterOptions[index],
                            onSelected: (selected) => controller.applyFilter(
                              controller.filterOptions[index],
                            ),
                            backgroundColor: AppColor.cardColor,
                            selectedColor: AppColor.primaryColor,
                            checkmarkColor: AppColor.surfaceColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: AppRadius.all(20),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          // IPD List
          Expanded(
            child: Obx(() {
              if (controller.isLoading) {
                return const LoadingWidget();
              }

              if (controller.filteredIpdList.isEmpty) {
                return NoDataFoundWidget();
              }

              return RefreshIndicator(
                onRefresh: () => controller.refreshData(),
                color: AppColor.primaryColor,
                child: ListView.builder(
                  padding: AppPaddings.all(16),
                  itemCount: controller.filteredIpdList.length,
                  itemBuilder: (context, index) {
                    final ipd = controller.filteredIpdList[index];
                    return _buildIpdCard(ipd);
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildIpdCard(IpdData ipd) {
    return Stack(
      children: [
        Container(
          margin: AppPaddings.only(bottom: 12),
          decoration: BoxDecoration(
            color: AppColor.surfaceColor,
            borderRadius: AppRadius.all(12),
            boxShadow: [
              BoxShadow(
                color: AppColor.shadowColor,
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: InkWell(
            onTap: () => IpdBottomSheet().viewIpdDetails(ipd),
            borderRadius: AppRadius.all(12),
            child: Padding(
              padding: AppPaddings.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  Row(
                    children: [
                      // Patient Name and IPD
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ipd.patientName ?? 'N/A',
                              style: MyTextTheme.largeBCB.copyWith(
                                color: AppColor.textPrimary,
                              ),
                            ),
                            Spacing.h(2),
                            Text(
                              'IPD: ${ipd.ipdNo}',
                              style: MyTextTheme.smallBCB.copyWith(
                                color: AppColor.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Patient Type Badge
                      Container(
                        padding: AppPaddings.symmetric(h: 8, v: 4),
                        decoration: BoxDecoration(
                          color: controller
                              .getPatientTypeColor(ipd.patientType)
                              .withOpacity(0.1),
                          borderRadius: AppRadius.all(16),
                          border: Border.all(
                            color: controller.getPatientTypeColor(
                              ipd.patientType,
                            ),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          ipd.patientType ?? 'N/A',
                          style: MyTextTheme.smallBCB.copyWith(
                            color: controller.getPatientTypeColor(
                              ipd.patientType,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Spacing.h(12),
                  // Patient Details Row 1
                  Row(
                    children: [
                      // Age and Gender
                      Expanded(
                        child: Row(
                          children: [
                            Icon(
                              controller.getGenderIcon(ipd.gender),
                              size: 16.r,
                              color: AppColor.textSecondary,
                            ),
                            Spacing.w(4),
                            Text(
                              '${ipd.age} yrs, ${ipd.gender}',
                              style: MyTextTheme.smallBCN,
                            ),
                          ],
                        ),
                      ),
                      // Mobile Number
                      Row(
                        children: [
                          Icon(
                            Icons.phone,
                            size: 16.r,
                            color: AppColor.textSecondary,
                          ),
                          Spacing.w(4),
                          Text(
                            ipd.mobileNo ?? 'N/A',
                            style: MyTextTheme.smallBCN,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacing.h(8),
                  // Doctor and Department Row
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(
                              Icons.local_hospital,
                              size: 16.r,
                              color: AppColor.textSecondary,
                            ),
                            Spacing.w(4),
                            Expanded(
                              child: Text(
                                'Dr. ${ipd.drName}',
                                style: MyTextTheme.smallBCN,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        ipd.deptName ?? 'N/A',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  Spacing.h(8),
                  // Admission Date
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16.r,
                        color: AppColor.textSecondary,
                      ),
                      Spacing.w(4),
                      Text(
                        'Admitted: ${ipd.admitDate}',
                        style: MyTextTheme.smallBCN,
                      ),
                    ],
                  ),
                  Spacing.h(8),
                  // Advance Payment
                  Container(
                    padding: AppPaddings.symmetric(v: 8),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: AppColor.borderColor, width: 1),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Advance Payment
                        Row(
                          children: [
                            Icon(
                              Icons.currency_rupee,
                              size: 16.r,
                              color: AppColor.successColor,
                            ),
                            Text(
                              'Advance: ₹${ipd.advance?.toStringAsFixed(0) ?? '0'}',
                              style: MyTextTheme.mediumBCB.copyWith(
                                color: AppColor.successColor,
                              ),
                            ),
                          ],
                        ),
                        // Payment Type
                        Container(
                          padding: AppPaddings.symmetric(h: 8, v: 4),
                          decoration: BoxDecoration(
                            color: AppColor.cardColor,
                            borderRadius: AppRadius.all(12),
                          ),
                          child: Text(
                            ipd.payType ?? 'N/A',
                            style: MyTextTheme.smallBCN,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        Positioned(
          top: -10,
          right: -10,
          child: IconButton(
            icon: SvgAssets(
              path: Constant.editIcon,
              colorFilter: ColorFilter.mode(
                AppColor.primaryColor,
                BlendMode.srcIn,
              ),
            ),
            onPressed: () {
              Get.toNamed(AppRoutes.createIpdRegistration, arguments: ipd);
            },
          ),
        ),
      ],
    );
  }
}
