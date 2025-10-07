import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hms/app_manager/loading_widget.dart';
import 'package:hms/app_manager/my_appbar.dart';
import 'package:hms/app_manager/no_data_found_widget.dart';
import 'package:hms/app_manager/svg_assets.dart';
import 'package:hms/app_manager/utils/constant.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/main.dart';
import 'package:hms/screens/receptionist_role/petient_registration/controller/get_petient_controller.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/data_model/patient_model.dart';

import '../../../../core/routes/app_routes.dart';

class GetPetientView extends BasePage<GetPatientController> {
  const GetPetientView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      appBar: MyAppbar(
        title: 'Patient Registration',
        action: [
          IconButton(
            onPressed: () => controller.refreshData(),
            icon: const Icon(Icons.refresh, color: AppColor.surfaceColor),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: Text(
          'Create Patient Registration',
          style: MyTextTheme.smallBCB.copyWith(color: AppColor.surfaceColor),
        ),
        onPressed: () async {
          var result = await Get.toNamed(AppRoutes.createPatientRegistration);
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
                  hintText: 'Search by name, OPD no, mobile, doctor...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColor.textTertiary,
                  ),
                  onChanged: (value) => controller.searchPatients(value ?? ''),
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
                    itemCount: controller.filterOptions.value.length,
                    itemBuilder: (context, index) {
                      // final filter = controller.filterOptions.value[index];
                      // final isSelected =
                      //     controller.selectedFilter.value == filter;
                      return Padding(
                        padding: AppPaddings.only(right: 8),
                        child: Obx(
                          () => FilterChip(
                            label: Text(
                              controller.filterOptions.value[index],
                              style: MyTextTheme.smallBCB.copyWith(
                                color:
                                    controller.selectedFilter.value ==
                                        controller.filterOptions.value[index]
                                    ? AppColor.surfaceColor
                                    : AppColor.textSecondary,
                              ),
                            ),
                            selected:
                                controller.selectedFilter.value ==
                                controller.filterOptions.value[index],
                            onSelected: (selected) => controller.applyFilter(
                              controller.filterOptions.value[index],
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
          // Patient List
          Expanded(
            child: Obx(() {
              if (controller.isLoading) {
                return const LoadingWidget();
              }

              if (controller.filteredPatientList.isEmpty) {
                return NoDataFoundWidget();
              }

              return RefreshIndicator(
                onRefresh: () => controller.refreshData(),
                color: AppColor.primaryColor,
                child: ListView.builder(
                  padding: AppPaddings.all(16),
                  itemCount: controller.filteredPatientList.length,
                  itemBuilder: (context, index) {
                    final patient = controller.filteredPatientList[index];
                    return _buildPatientCard(patient);
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientCard(PatientData patient) {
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
            onTap: () => controller.viewPatientDetails(patient),
            borderRadius: AppRadius.all(12),
            child: Padding(
              padding: AppPaddings.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  Row(
                    children: [
                      // Patient Name and OPD
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              patient.patientName ?? '',
                              style: MyTextTheme.largeBCB.copyWith(
                                color: AppColor.textPrimary,
                              ),
                            ),
                            Spacing.h(2),
                            Text(
                              'OPD: ${patient.opdNo}',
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
                              .getPatientTypeColor(patient.patientType ?? '')
                              .withOpacity(0.1),
                          borderRadius: AppRadius.all(16),
                          border: Border.all(
                            color: controller.getPatientTypeColor(
                              patient.patientType ?? '',
                            ),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          patient.patientType ?? '',
                          style: MyTextTheme.smallBCB.copyWith(
                            color: controller.getPatientTypeColor(
                              patient.patientType ?? '',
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
                              controller.getGenderIcon(patient.gender ?? ''),
                              size: 16.r,
                              color: AppColor.textSecondary,
                            ),
                            Spacing.w(4),
                            Text(
                              '${patient.age} yrs, ${patient.gender}',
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
                            patient.mobileNo ?? '',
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
                                'Dr. ${patient.drName}',
                                style: MyTextTheme.smallBCN,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        patient.depName ?? '',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  Spacing.h(8),
                  // Symptoms
                  if (patient.symptoms!.isNotEmpty &&
                      patient.symptoms != null) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.sick,
                          size: 16.r,
                          color: AppColor.textSecondary,
                        ),
                        Spacing.w(4),
                        Expanded(
                          child: Text(
                            'Symptoms: ${patient.symptoms}',
                            style: MyTextTheme.smallBCN,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    Spacing.h(8),
                  ],
                  // Footer Row - Fee and Date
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
                        // Fee Information
                        Row(
                          children: [
                            Icon(
                              Icons.currency_rupee,
                              size: 16.r,
                              color: AppColor.successColor,
                            ),
                            Text(
                              '₹${patient.netAmount != null ? patient.netAmount!.toStringAsFixed(0) : ''}',
                              style: MyTextTheme.mediumBCB.copyWith(
                                color: AppColor.successColor,
                              ),
                            ),
                            if (patient.discount != null &&
                                patient.discount! > 0) ...[
                              Spacing.w(8),
                              Text(
                                '(₹${patient.fee != null ? patient.fee!.toStringAsFixed(0) : ''})',
                                style: MyTextTheme.smallBCN.copyWith(
                                  decoration: TextDecoration.lineThrough,
                                  color: AppColor.textTertiary,
                                ),
                              ),
                            ],
                          ],
                        ),
                        // Entry Date
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              size: 14.r,
                              color: AppColor.textTertiary,
                            ),
                            Spacing.w(4),
                            Text(
                              controller.getFormattedDate(
                                patient.entryDate ?? '',
                              ),
                              style: MyTextTheme.smallBCN.copyWith(
                                color: AppColor.textTertiary,
                              ),
                            ),
                          ],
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
              Get.toNamed(
                AppRoutes.createPatientRegistration,
                arguments: patient,
              );
            },
          ),
        ),
      ],
    );
  }
}
