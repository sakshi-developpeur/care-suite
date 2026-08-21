import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/core/value/dimension.dart';

class CustomTimePicker extends StatefulWidget {
  final String? initialTime;
  final Function(String) onTimeSelected;
  final String label;
  final String hint;

  const CustomTimePicker({
    super.key,
    this.initialTime,
    required this.onTimeSelected,
    required this.label,
    required this.hint,
  });

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  String? selectedHour;
  String? selectedMinute;
  final List<String> hours = List.generate(24, (index) => (index).toString().padLeft(2, '0'));
  final List<String> minutes = List.generate(60, (index) => (index).toString().padLeft(2, '0'));

  @override
  void initState() {
    super.initState();
    if (widget.initialTime != null && widget.initialTime!.isNotEmpty) {
      final parts = widget.initialTime!.split(':');
      if (parts.length == 2) {
        selectedHour = parts[0];
        selectedMinute = parts[1];
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(
                Icons.access_time,
                color: AppColor.primaryColor,
                size: 24.sp,
              ),
              Spacing.w(12.w),
              Text(
                widget.label,
                style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
              ),
            ],
          ),
          Spacing.h(20.h),
          
          // Time Selection
          Row(
            children: [
              // Hour Selection
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hour',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                    Spacing.h(8.h),
                    Container(
                      height: 200.h,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColor.borderColor),
                        borderRadius: AppRadius.all(8.r),
                      ),
                      child: ListView.builder(
                        itemCount: hours.length,
                        itemBuilder: (context, index) {
                          final hour = hours[index];
                          final isSelected = selectedHour == hour;
                          return Container(
                            decoration: BoxDecoration(
                              color: isSelected ? AppColor.primaryColor.withOpacity(0.1) : Colors.transparent,
                              borderRadius: AppRadius.all(4.r),
                            ),
                            child: ListTile(
                              title: Text(
                                hour,
                                style: MyTextTheme.mediumBCB.copyWith(
                                  color: isSelected ? AppColor.primaryColor : AppColor.textPrimary,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              onTap: () {
                                setState(() {
                                  selectedHour = hour;
                                });
                                _updateTime();
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              
              Spacing.w(16.w),
              
              // Minute Selection
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Minute',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                    ),
                    Spacing.h(8.h),
                    Container(
                      height: 200.h,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColor.borderColor),
                        borderRadius: AppRadius.all(8.r),
                      ),
                      child: ListView.builder(
                        itemCount: minutes.length,
                        itemBuilder: (context, index) {
                          final minute = minutes[index];
                          final isSelected = selectedMinute == minute;
                          return Container(
                            decoration: BoxDecoration(
                              color: isSelected ? AppColor.primaryColor.withOpacity(0.1) : Colors.transparent,
                              borderRadius: AppRadius.all(4.r),
                            ),
                            child: ListTile(
                              title: Text(
                                minute,
                                style: MyTextTheme.mediumBCB.copyWith(
                                  color: isSelected ? AppColor.primaryColor : AppColor.textPrimary,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              onTap: () {
                                setState(() {
                                  selectedMinute = minute;
                                });
                                _updateTime();
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          Spacing.h(20.h),
          
          // Selected Time Display
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(8.r),
              border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
            ),
            child: Column(
              children: [
                Text(
                  'Selected Time',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textTertiary,
                    fontSize: 12.sp,
                  ),
                ),
                Spacing.h(4.h),
                Text(
                  selectedHour != null && selectedMinute != null 
                    ? '$selectedHour:$selectedMinute'
                    : '--:--',
                  style: MyTextTheme.largeBCB.copyWith(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 24.sp,
                  ),
                ),
              ],
            ),
          ),
          
          Spacing.h(20.h),
          
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.textTertiary,
                    foregroundColor: AppColor.surfaceColor,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.all(8.r),
                    ),
                  ),
                  child: Text(
                    'Cancel',
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.surfaceColor),
                  ),
                ),
              ),
              Spacing.w(16.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: selectedHour != null && selectedMinute != null
                    ? () {
                        widget.onTimeSelected('$selectedHour:$selectedMinute');
                        Navigator.of(context).pop();
                      }
                    : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.successColor,
                    foregroundColor: AppColor.surfaceColor,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.all(8.r),
                    ),
                  ),
                  child: Text(
                    'Select',
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.surfaceColor),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _updateTime() {
    if (selectedHour != null && selectedMinute != null) {
      widget.onTimeSelected('$selectedHour:$selectedMinute');
    }
  }
}
