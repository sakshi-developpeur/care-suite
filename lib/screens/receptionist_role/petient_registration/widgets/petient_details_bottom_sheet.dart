import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';

import '../../../../data_model/patient_model.dart';

class PetientDetailsBottomSheet {
  // Your existing PatientData model (already defined)

  // Method to show bottom sheet with patient details
  void showPatientDetailsBottomSheet(PatientData patient) {
    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppRadius.only(topLeft: 20, topRight: 20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with close button
            Container(
              padding: AppPaddings.symmetric(h: 16, v: 12),
              decoration: BoxDecoration(
                color: AppColor.primaryColor.withValues(alpha: 0.2),
                borderRadius: AppRadius.only(topLeft: 20, topRight: 20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Patient Details',
                    style: MyTextTheme.largeBCB.copyWith(
                      color: AppColor.primaryColor,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Get.back(),
                    color: AppColor.primaryColor,
                  ),
                ],
              ),
            ),

            // Scrollable content
            Flexible(
              child: SingleChildScrollView(
                padding: AppPaddings.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Personal Information Section
                    _buildSectionTitle('Personal Information'),
                    Spacing.h(12),
                    _buildInfoCard([
                      _buildInfoRow(
                        'OPD No:',
                        patient.opdNo ?? '',
                        Icons.receipt,
                      ),
                      _buildInfoRow(
                        'Patient Name:',
                        patient.patientName ?? '',
                        Icons.person,
                      ),
                      _buildInfoRow(
                        'Father\'s Name:',
                        patient.fatherName ?? '',
                        Icons.family_restroom,
                      ),
                      _buildInfoRow('Age:', '${patient.age} years', Icons.cake),
                      _buildInfoRow('Gender:', patient.gender ?? '', Icons.wc),
                      _buildInfoRow(
                        'Marital Status:',
                        patient.maritalStatus ?? '',
                        Icons.favorite,
                      ),
                    ]),

                    Spacing.h(20),

                    // Contact Information Section
                    _buildSectionTitle('Contact Information'),
                    Spacing.h(12),
                    _buildInfoCard([
                      _buildInfoRow(
                        'Mobile No:',
                        patient.mobileNo ?? '',
                        Icons.phone,
                      ),
                      _buildInfoRow(
                        'Address:',
                        patient.address ?? '',
                        Icons.home,
                        maxLines: 2,
                      ),
                    ]),

                    Spacing.h(20),

                    // Medical Information Section
                    _buildSectionTitle('Medical Information'),
                    Spacing.h(12),
                    _buildInfoCard([
                      _buildInfoRow(
                        'Doctor:',
                        patient.drName ?? '',
                        Icons.medical_services,
                      ),
                      _buildInfoRow(
                        'Department:',
                        patient.depName ?? '',
                        Icons.local_hospital,
                      ),
                      _buildInfoRow(
                        'Symptoms:',
                        patient.symptoms == null || patient.symptoms!.isEmpty
                            ? 'N/A'
                            : patient.symptoms.toString(),
                        Icons.sick,
                        maxLines: 3,
                      ),
                      _buildInfoRow(
                        'Patient Type:',
                        patient.patientType ?? '',
                        Icons.category,
                      ),
                      _buildInfoRow(
                        'Referred By:',
                        patient.refBy == null || patient.refBy!.isEmpty
                            ? 'Self'
                            : patient.refBy.toString(),
                        Icons.person_add,
                      ),
                    ]),

                    Spacing.h(20),

                    // Additional Details Section
                    _buildSectionTitle('Additional Details'),
                    Spacing.h(12),
                    _buildInfoCard([
                      _buildInfoRow(
                        'Occupation:',
                        patient.occupation ?? 'N/A',
                        Icons.work,
                      ),
                      _buildInfoRow(
                        'Aadhar No:',
                        patient.aadharNo ?? 'N/A',
                        Icons.credit_card,
                      ),
                      _buildInfoRow(
                        'Ayushman ID:',
                        patient.aayushmanIdNo ?? 'N/A',
                        Icons.medical_information,
                      ),
                      if (patient.waitingNo != null)
                        _buildInfoRow(
                          'Waiting No:',
                          patient.waitingNo.toString(),
                          Icons.queue,
                        ),
                    ]),

                    Spacing.h(20),

                    // Payment Information Section
                    _buildSectionTitle('Payment Information'),
                    Spacing.h(12),
                    _buildInfoCard([
                      _buildInfoRow(
                        'Payment Type:',
                        patient.payType ?? '',
                        Icons.payment,
                      ),
                      _buildInfoRow(
                        'Fee:',
                        '₹${patient.fee!.toStringAsFixed(2)}',
                        Icons.money,
                      ),
                      if (patient.discount != null && patient.discount! > 0)
                        _buildInfoRow(
                          'Discount:',
                          '₹${patient.discount!.toStringAsFixed(2)}',
                          Icons.discount,
                        ),
                      _buildInfoRow(
                        'Net Amount:',
                        '₹${patient.netAmount!.toStringAsFixed(2)}',
                        Icons.account_balance_wallet,
                        isHighlight: true,
                      ),
                    ]),

                    Spacing.h(12),

                    // Entry Date
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 16,
                            color: Colors.grey.shade700,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Entry Date: ${patient.entryDate}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Spacing.h(16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
      enableDrag: true,
    );
  }

  // Helper widget for section titles
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
    );
  }

  // Helper widget for info card container
  Widget _buildInfoCard(List<Widget> children) {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  // Helper widget for individual info rows
  Widget _buildInfoRow(
    String label,
    String value,
    IconData icon, {
    int maxLines = 1,
    bool isHighlight = false,
  }) {
    return Padding(
      padding: AppPaddings.symmetric(v: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: isHighlight ? Colors.green.shade700 : AppColor.primaryColor,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: MyTextTheme.smallBCB),
                SizedBox(height: 2),
                Text(
                  value,
                  maxLines: maxLines,
                  overflow: TextOverflow.ellipsis,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: isHighlight ? Colors.green.shade700 : Colors.black87,
                    fontWeight: isHighlight ? FontWeight.bold : FontWeight.w600,
                  ),
                  // style: TextStyle(
                  //   fontSize: 15,
                  //   color: isHighlight ? Colors.green.shade700 : Colors.black87,
                  //   fontWeight: isHighlight ? FontWeight.bold : FontWeight.w600,
                  // ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
