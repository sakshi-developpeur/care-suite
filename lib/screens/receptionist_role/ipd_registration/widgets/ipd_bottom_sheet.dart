import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/ipd_model.dart';

class IpdBottomSheet {
  viewIpdDetails(IpdData ipd) {
    Get.bottomSheet(
      _buildIpdDetailsSheet(ipd),
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: true,
    );
  }

  // Build modern IPD details bottom sheet
  Widget _buildIpdDetailsSheet(IpdData ipd) {
    return Container(
      height: Get.height * 0.85,
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Drag Handle
          // Container(
          //   margin: EdgeInsets.only(top: 12, bottom: 8),
          //   width: 40,
          //   height: 4,
          //   decoration: BoxDecoration(
          //     color: AppColor.borderColor,
          //     borderRadius: BorderRadius.circular(2),
          //   ),
          // ),

          // Header with gradient background
          Container(
            padding: EdgeInsets.fromLTRB(24, 8, 16, 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColor.primaryColor.withValues(alpha: 0.1),
                  AppColor.surfaceColor,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: AppPaddings.all(12),
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor.withValues(alpha: 0.1),
                    borderRadius: AppRadius.all(12),
                  ),
                  child: Icon(
                    Icons.medical_information_rounded,
                    color: AppColor.primaryColor,
                    size: 28,
                  ),
                ),
                Spacing.w(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('IPD Details', style: MyTextTheme.largeBCB),
                      Spacing.h(4),
                      Text(
                        'Complete patient information',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: AppColor.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                Spacing.w(8),
                Container(
                  decoration: BoxDecoration(
                    color: AppColor.surfaceColor,
                    borderRadius: AppRadius.all(10),
                    border: Border.all(color: AppColor.borderColor),
                  ),
                  child: IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(Icons.close, color: AppColor.textSecondary),
                    padding: EdgeInsets.all(8),
                    constraints: BoxConstraints(),
                  ),
                ),
              ],
            ),
          ),

          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  // Patient Card with status badge
                  _buildPatientCard(ipd),
                  Spacing.h(16),

                  // Personal Information Section
                  _buildSection(
                    title: 'Personal Information',
                    icon: Icons.person_rounded,
                    iconColor: Colors.blue,
                    children: [
                      _buildModernDetailRow(
                        icon: Icons.badge_rounded,
                        label: 'IPD No',
                        value: ipd.ipdNo ?? 'N/A',
                        iconBgColor: Colors.purple.withValues(alpha: 0.1),
                        iconColor: Colors.purple,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.person_outline_rounded,
                        label: 'Patient Name',
                        value: ipd.patientName ?? 'N/A',
                        iconBgColor: Colors.blue.withValues(alpha: 0.1),
                        iconColor: Colors.blue,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.family_restroom_rounded,
                        label: 'Father Name',
                        value: ipd.fatherName ?? 'N/A',
                        iconBgColor: Colors.indigo.withValues(alpha: 0.1),
                        iconColor: Colors.indigo,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.cake_rounded,
                        label: 'Age',
                        value: ipd.age?.toString() ?? 'N/A',
                        iconBgColor: Colors.orange.withValues(alpha: 0.1),
                        iconColor: Colors.orange,
                      ),
                      _buildModernDetailRow(
                        icon: getGenderIcon(ipd.gender),
                        label: 'Gender',
                        value: ipd.gender ?? 'N/A',
                        iconBgColor: Colors.pink.withValues(alpha: 0.1),
                        iconColor: Colors.pink,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.phone_rounded,
                        label: 'Mobile',
                        value: ipd.mobileNo ?? 'N/A',
                        iconBgColor: Colors.green.withValues(alpha: 0.1),
                        iconColor: Colors.green,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.location_on_rounded,
                        label: 'Address',
                        value: ipd.address ?? 'N/A',
                        iconBgColor: Colors.red.withValues(alpha: 0.1),
                        iconColor: Colors.red,
                        isFullWidth: true,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.credit_card_rounded,
                        label: 'Aadhar No',
                        value: ipd.aadharNo ?? 'N/A',
                        iconBgColor: Colors.teal.withValues(alpha: 0.1),
                        iconColor: Colors.teal,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.medical_services_rounded,
                        label: 'Aayushman ID',
                        value: ipd.aayushmanIdNo ?? 'N/A',
                        iconBgColor: Colors.cyan.withValues(alpha: 0.1),
                        iconColor: Colors.cyan,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.work_rounded,
                        label: 'Occupation',
                        value: ipd.occupation ?? 'N/A',
                        iconBgColor: Colors.amber.withValues(alpha: 0.1),
                        iconColor: Colors.amber,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.favorite_rounded,
                        label: 'Marital Status',
                        value: ipd.maritalStatus ?? 'N/A',
                        iconBgColor: Colors.pink.shade100.withValues(
                          alpha: 0.5,
                        ),
                        iconColor: Colors.pink.shade700,
                      ),
                    ],
                  ),
                  Spacing.h(16),

                  // Admission Information Section
                  _buildSection(
                    title: 'Admission Information',
                    icon: Icons.local_hospital_rounded,
                    iconColor: Colors.green,
                    children: [
                      _buildModernDetailRow(
                        icon: Icons.calendar_today_rounded,
                        label: 'Admit Date',
                        value: ipd.admitDate ?? 'N/A',
                        iconBgColor: Colors.blue.withValues(alpha: 0.1),
                        iconColor: Colors.blue,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.access_time_rounded,
                        label: 'Admit Time',
                        value: ipd.admitTime ?? 'N/A',
                        iconBgColor: Colors.orange.withValues(alpha: 0.1),
                        iconColor: Colors.orange,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.medical_services_outlined,
                        label: 'Doctor',
                        value: ipd.drName ?? 'N/A',
                        iconBgColor: Colors.green.withValues(alpha: 0.1),
                        iconColor: Colors.green,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.business_rounded,
                        label: 'Department',
                        value: ipd.deptName ?? 'N/A',
                        iconBgColor: Colors.purple.withValues(alpha: 0.1),
                        iconColor: Colors.purple,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.meeting_room_rounded,
                        label: 'Room Type',
                        value: ipd.roomTypeName ?? 'N/A',
                        iconBgColor: Colors.indigo.withValues(alpha: 0.1),
                        iconColor: Colors.indigo,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.bed_rounded,
                        label: 'Bed No',
                        value: ipd.roomBedNo ?? 'N/A',
                        iconBgColor: Colors.cyan.withValues(alpha: 0.1),
                        iconColor: Colors.cyan,
                      ),
                    ],
                  ),
                  Spacing.h(16),

                  // Payment Information Section
                  _buildSection(
                    title: 'Payment Information',
                    icon: Icons.payment_rounded,
                    iconColor: Colors.orange,
                    children: [
                      _buildModernDetailRow(
                        icon: Icons.emergency_rounded,
                        label: 'Patient Type',
                        value: ipd.patientType ?? 'N/A',
                        iconBgColor: getPatientTypeColor(
                          ipd.patientType,
                        ).withValues(alpha: 0.1),
                        iconColor: getPatientTypeColor(ipd.patientType),
                      ),
                      _buildModernDetailRow(
                        icon: Icons.account_balance_wallet_rounded,
                        label: 'Payment Type',
                        value: ipd.payType ?? 'N/A',
                        iconBgColor: Colors.blue.withValues(alpha: 0.1),
                        iconColor: Colors.blue,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.currency_rupee_rounded,
                        label: 'Advance',
                        value: '₹${ipd.advance?.toStringAsFixed(2) ?? '0.00'}',
                        iconBgColor: Colors.green.withValues(alpha: 0.1),
                        iconColor: Colors.green,
                        isHighlighted: true,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.person_add_rounded,
                        label: 'Referred By',
                        value: ipd.refBy ?? 'N/A',
                        iconBgColor: Colors.teal.withValues(alpha: 0.1),
                        iconColor: Colors.teal,
                      ),
                      _buildModernDetailRow(
                        icon: Icons.shield_rounded,
                        label: 'Insurance Company',
                        value: ipd.insuranceCompnyName ?? 'N/A',
                        iconBgColor: Colors.purple.withValues(alpha: 0.1),
                        iconColor: Colors.purple,
                        isFullWidth: true,
                      ),
                    ],
                  ),
                  Spacing.h(20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Build patient card with status
  Widget _buildPatientCard(IpdData ipd) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.primaryColor.withValues(alpha: 0.1),
            AppColor.primaryColor.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColor.primaryColor.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              getGenderIcon(ipd.gender),
              color: AppColor.primaryColor,
              size: 32,
            ),
          ),
          Spacing.w(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ipd.patientName ?? 'N/A',
                  style: MyTextTheme.largeBCB,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Spacing.h(4),
                Row(
                  children: [
                    Icon(
                      Icons.badge_rounded,
                      size: 14,
                      color: AppColor.textSecondary,
                    ),
                    Spacing.w(4),
                    Text(
                      ipd.ipdNo ?? 'N/A',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: getPatientTypeColor(
                ipd.patientType,
              ).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: getPatientTypeColor(
                  ipd.patientType,
                ).withValues(alpha: 0.3),
              ),
            ),
            child: Text(
              ipd.patientType ?? 'N/A',
              style: MyTextTheme.smallBCB.copyWith(
                color: getPatientTypeColor(ipd.patientType),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Build section with header
  Widget _buildSection({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColor.borderColor.withValues(alpha: 0.5)),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                Spacing.w(12),
                Text(title, style: MyTextTheme.largeBCB),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  // Build modern detail row with icons
  Widget _buildModernDetailRow({
    required IconData icon,
    required String label,
    required String value,
    required Color iconBgColor,
    required Color iconColor,
    bool isFullWidth = false,
    bool isHighlighted = false,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isHighlighted
            ? iconBgColor.withValues(alpha: 0.3)
            : AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isHighlighted
              ? iconColor.withValues(alpha: 0.3)
              : AppColor.borderColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        crossAxisAlignment: isFullWidth
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          Spacing.w(12),
          Expanded(
            flex: isFullWidth ? 1 : 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.textSecondary,
                    fontSize: 12,
                  ),
                ),
                Spacing.h(2),
                Text(
                  value,
                  style: MyTextTheme.smallBCB.copyWith(
                    fontWeight: isHighlighted
                        ? FontWeight.w600
                        : FontWeight.w500,
                  ),
                  maxLines: isFullWidth ? 3 : 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color getPatientTypeColor(String? patientType) {
    switch (patientType?.toLowerCase()) {
      case 'emergency':
        return AppColor.errorColor;
      case 'normal':
        return AppColor.successColor;
      default:
        return AppColor.primaryColor;
    }
  }

  // Get gender icon
  IconData getGenderIcon(String? gender) {
    switch (gender?.toLowerCase()) {
      case 'male':
        return Icons.male;
      case 'female':
        return Icons.female;
      default:
        return Icons.person;
    }
  }
}
