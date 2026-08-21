import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/doctor_model.dart';
import 'package:lottie/lottie.dart';
import '../controller/doctor_controller.dart';
import '../../../../app_manager/utils/constant.dart';

class DoctorView extends BasePage<DoctorController> {
  const DoctorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      appBar: _buildAppBar(),
      body: Obx(() => controller.isLoading
          ? _buildLoadingView()
          : _buildMainContent()),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Row(
        children: [
          Icon(
            Icons.person,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Doctor Master',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.surfaceColor),
          ),
        ],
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
      child: Lottie.asset(
        Constant.loading,
        height: 150.h,
        width: 150.w,
      ),
    );
  }

  Widget _buildMainContent() {
    return SingleChildScrollView(
      padding: AppPaddings.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Form Section
          _buildFormSection(),
          Spacing.h(24.h),
          
          // Search Section
          _buildSearchSection(),
          Spacing.h(16.h),
          
          // Doctor List
          _buildDoctorList(),
        ],
      ),
    );
  }

  Widget _buildFormSection() {
    return Container(
      padding: AppPaddings.all(20.w),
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
            Obx(() => Text(
              controller.isEditMode.value ? 'Edit Doctor' : 'Add Doctor',
              style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
            )),
            Spacing.h(20.h),
            
            // Form Fields
            _buildFormFields(),
            Spacing.h(24.h),
            
            // Action Buttons
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildFormFields() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return _buildMobileForm(context);
        } else {
          return _buildDesktopForm(context);
        }
      },
    );
  }

  Widget _buildMobileForm(BuildContext context) {
    return Column(
      children: [
        // Dr Name
        MyTextField(
          controller: controller.drNameController,
          labelText: 'Dr. Name',
          hintText: 'Enter doctor name',
          prefixIcon: Icon(Icons.person, color: AppColor.primaryLight, size: 20),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter doctor name';
            }
            return null;
          },
        ),
        Spacing.h(16.h),

        // Age
        MyTextField(
          controller: controller.ageController,
          labelText: 'Age',
          hintText: 'Enter age',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.cake, color: AppColor.primaryLight, size: 20),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter age';
            }
            if (int.tryParse(value) == null) {
              return 'Please enter valid age';
            }
            return null;
          },
        ),
        Spacing.h(16.h),

        // Department
        _buildDepartmentDropdown(),
        Spacing.h(16.h),

        // Gender
        _buildGenderDropdown(),
        Spacing.h(16.h),

        // Contact No
        MyTextField(
          controller: controller.contactNoController,
          labelText: 'Contact No.',
          hintText: 'Enter contact number',
          keyboardType: TextInputType.phone,
          prefixIcon: Icon(Icons.phone, color: AppColor.primaryLight, size: 20),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter contact number';
            }
            return null;
          },
        ),
        Spacing.h(16.h),

        // Address
        MyTextField(
          controller: controller.addressController,
          labelText: 'Address',
          hintText: 'Enter address',
          prefixIcon: Icon(Icons.location_on, color: AppColor.primaryLight, size: 20),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter address';
            }
            return null;
          },
        ),
        Spacing.h(16.h),

        // Licence No
        MyTextField(
          controller: controller.licenceNoController,
          labelText: 'Licence No',
          hintText: 'Enter licence number',
          prefixIcon: Icon(Icons.verified, color: AppColor.primaryLight, size: 20),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter licence number';
            }
            return null;
          },
        ),
        Spacing.h(16.h),

        // Specialization
        MyTextField(
          controller: controller.specializationController,
          labelText: 'Specialization',
          hintText: 'Enter specialization',
          prefixIcon: Icon(Icons.medical_services, color: AppColor.primaryLight, size: 20),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter specialization';
            }
            return null;
          },
        ),
        Spacing.h(16.h),

        // Qualification
        _buildQualificationSection(),
        Spacing.h(16.h),

        // Consultancy Charge
        MyTextField(
          controller: controller.consultancyChargeController,
          labelText: 'Consultancy Charge',
          hintText: 'Enter consultancy charge',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryLight, size: 20),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter consultancy charge';
            }
            return null;
          },
        ),
        Spacing.h(16.h),

        // Dr Charges
        MyTextField(
          controller: controller.doctorChargeController,
          labelText: 'Dr. Charges',
          hintText: 'Enter doctor charge',
          keyboardType: TextInputType.number,
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryLight, size: 20),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter doctor charge';
            }
            return null;
          },
        ),
        Spacing.h(16.h),

        // Joining Date
        GestureDetector(
          onTap: () => controller.selectDate(context, controller.joiningDateController),
          child: MyTextField(
            controller: controller.joiningDateController,
            labelText: 'Joining Date',
            hintText: 'yy-mm-dd',
            prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryLight, size: 20),
            suffixIcon: Icon(Icons.calendar_today, color: AppColor.textTertiary, size: 20),
            enabled: false, // Make it read-only to show it's a date picker
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select joining date';
              }
              return null;
            },
          ),
        ),
        Spacing.h(16.h),

        // Relieving Date
        GestureDetector(
          onTap: () => controller.selectDate(context, controller.relievingDateController),
          child: MyTextField(
            controller: controller.relievingDateController,
            labelText: 'Relieving Date',
            hintText: 'yy-mm-dd',
            prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryLight, size: 20),
            suffixIcon: Icon(Icons.calendar_today, color: AppColor.textTertiary, size: 20),
            enabled: false, // Make it read-only to show it's a date picker
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopForm(BuildContext context) {
    return Column(
      children: [
        // Row 1: Dr Name, Age, Department, Gender
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.drNameController,
                labelText: 'Dr. Name',
                hintText: 'Enter doctor name',
                prefixIcon: Icon(Icons.person, color: AppColor.primaryLight, size: 20),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter doctor name';
                  }
                  return null;
                },
              ),
            ),
            Spacing.w(16.w),
            Expanded(
              child: MyTextField(
                controller: controller.ageController,
                labelText: 'Age',
                hintText: 'Enter age',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.cake, color: AppColor.primaryLight, size: 20),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter age';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter valid age';
                  }
                  return null;
                },
              ),
            ),
            Spacing.w(16.w),
            Expanded(
              child: _buildDepartmentDropdown(),
            ),
            Spacing.w(16.w),
            Expanded(
              child: _buildGenderDropdown(),
            ),
          ],
        ),
        Spacing.h(16.h),

        // Row 2: Contact No, Address, Licence No, Specialization
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.contactNoController,
                labelText: 'Contact No.',
                hintText: 'Enter contact number',
                keyboardType: TextInputType.phone,
                prefixIcon: Icon(Icons.phone, color: AppColor.primaryLight, size: 20),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter contact number';
                  }
                  return null;
                },
              ),
            ),
            Spacing.w(16.w),
            Expanded(
              child: MyTextField(
                controller: controller.addressController,
                labelText: 'Address',
                hintText: 'Enter address',
                prefixIcon: Icon(Icons.location_on, color: AppColor.primaryLight, size: 20),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter address';
                  }
                  return null;
                },
              ),
            ),
            Spacing.w(16.w),
            Expanded(
              child: MyTextField(
                controller: controller.licenceNoController,
                labelText: 'Licence No',
                hintText: 'Enter licence number',
                prefixIcon: Icon(Icons.verified, color: AppColor.primaryLight, size: 20),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter licence number';
                  }
                  return null;
                },
              ),
            ),
            Spacing.w(16.w),
            Expanded(
              child: MyTextField(
                controller: controller.specializationController,
                labelText: 'Specialization',
                hintText: 'Enter specialization',
                prefixIcon: Icon(Icons.medical_services, color: AppColor.primaryLight, size: 20),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter specialization';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        Spacing.h(16.h),

        // Row 3: Qualification
        Row(
          children: [
            Expanded(
              child: _buildQualificationSection(),
            ),
          ],
        ),
        Spacing.h(16.h),

        // Row 4: Charges
        Row(
          children: [
            Expanded(
              child: MyTextField(
                controller: controller.consultancyChargeController,
                labelText: 'Consultancy Charge',
                hintText: 'Enter consultancy charge',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryLight, size: 20),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter consultancy charge';
                  }
                  return null;
                },
              ),
            ),
            Spacing.w(16.w),
            Expanded(
              child: MyTextField(
                controller: controller.doctorChargeController,
                labelText: 'Dr. Charges',
                hintText: 'Enter doctor charge',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryLight, size: 20),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter doctor charge';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        Spacing.h(16.h),

        // Row 5: Dates
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => controller.selectDate(context, controller.joiningDateController),
                child: MyTextField(
                  controller: controller.joiningDateController,
                  labelText: 'Joining Date',
                  hintText: 'yy-mm-dd',
                  prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryLight, size: 20),
                  suffixIcon: Icon(Icons.calendar_today, color: AppColor.textTertiary, size: 20),
                  enabled: false, // Make it read-only to show it's a date picker
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select joining date';
                    }
                    return null;
                  },
                ),
              ),
            ),
            Spacing.w(16.w),
            Expanded(
              child: GestureDetector(
                onTap: () => controller.selectDate(context, controller.relievingDateController),
                child: MyTextField(
                  controller: controller.relievingDateController,
                  labelText: 'Relieving Date',
                  hintText: 'yy-mm-dd',
                  prefixIcon: Icon(Icons.calendar_today, color: AppColor.primaryLight, size: 20),
                  suffixIcon: Icon(Icons.calendar_today, color: AppColor.textTertiary, size: 20),
                  enabled: false, // Make it read-only to show it's a date picker
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }


  Widget _buildDepartmentDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Department',
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(8.h),
        Container(
          width: double.infinity,
          padding: AppPaddings.symmetric(h: 12.w, v: 8.h),
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.primaryLight, width: 1.5),
            borderRadius: AppRadius.all(8.r),
            color: AppColor.surfaceColor,
          ),
          child: DropdownButtonHideUnderline(
            child: Obx(() => DropdownButton<String>(
              value: controller.selectedDepartment.value.isEmpty ? null : controller.selectedDepartment.value,
              hint: Text(
                'Select Department',
                style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
              ),
              isExpanded: true,
              items: controller.getDepartmentOptions().map((String department) {
                return DropdownMenuItem<String>(
                  value: department,
                  child: Text(
                    department,
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  controller.selectedDepartment.value = newValue;
                }
              },
            )),
          ),
        ),
        Obx(() {
          if (controller.selectedDepartment.value.isEmpty) {
            return Padding(
              padding: AppPaddings.only(top: 4.h),
              child: Text(
                'Department is required',
                style: MyTextTheme.smallBCN.copyWith(color: AppColor.errorColor),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }

  Widget _buildGenderDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Gender',
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(8.h),
        Container(
          width: double.infinity,
          padding: AppPaddings.symmetric(h: 12.w, v: 8.h),
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.primaryLight, width: 1.5),
            borderRadius: AppRadius.all(8.r),
            color: AppColor.surfaceColor,
          ),
          child: DropdownButtonHideUnderline(
            child: Obx(() => DropdownButton<String>(
              value: controller.selectedGender.value.isEmpty ? null : controller.selectedGender.value,
              hint: Text(
                'Select Gender',
                style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
              ),
              isExpanded: true,
              items: controller.genderOptions.map((String gender) {
                return DropdownMenuItem<String>(
                  value: gender,
                  child: Text(
                    gender,
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  controller.selectedGender.value = newValue;
                }
              },
            )),
          ),
        ),
        Obx(() {
          if (controller.selectedGender.value.isEmpty) {
            return Padding(
              padding: AppPaddings.only(top: 4.h),
              child: Text(
                'Gender is required',
                style: MyTextTheme.smallBCN.copyWith(color: AppColor.errorColor),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }

  Widget _buildQualificationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Qualification',
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(8.h),
        Container(
          padding: AppPaddings.all(12.w),
          decoration: BoxDecoration(
            border: Border.all(color: AppColor.primaryLight, width: 1.5),
            borderRadius: AppRadius.all(8.r),
            color: AppColor.surfaceColor,
          ),
          child: Column(
            children: [
              // Selected Qualifications
              Obx(() => Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: controller.selectedQualifications.map((qual) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.1),
                      borderRadius: AppRadius.all(16.r),
                      border: Border.all(color: AppColor.primaryColor, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          qual,
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.primaryColor,
                            fontSize: 12.sp,
                          ),
                        ),
                        Spacing.w(4.w),
                        GestureDetector(
                          onTap: () => controller.removeQualification(qual),
                          child: Icon(
                            Icons.close,
                            size: 16.sp,
                            color: AppColor.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              )),
              Spacing.h(8.h),
              
              // Add Qualification Dropdown
              DropdownButtonHideUnderline(
                child: DropdownButtonFormField<String>(
                  value: null,
                  hint: Text(
                    'Select Qualification',
                    style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  items: controller.qualificationOptions
                      .where((qual) => !controller.selectedQualifications.contains(qual))
                      .map((String qualification) {
                    return DropdownMenuItem<String>(
                      value: qualification,
                      child: Text(
                        qualification,
                        style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textPrimary),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      controller.addQualification(value);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
        Obx(() {
          if (controller.selectedQualifications.isEmpty) {
            return Padding(
              padding: AppPaddings.only(top: 4.h),
              child: Text(
                'At least one qualification is required',
                style: MyTextTheme.smallBCN.copyWith(color: AppColor.errorColor),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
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
                  child: MyButton(
                    title: 'Cancel',
                    onPress: controller.cancelEdit,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.h(12.h),
              ] else ...[
                SizedBox(
                  width: double.infinity,
                  child: MyButton(
                    title: 'Refresh',
                    onPress: controller.refreshData,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.refresh, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.h(12.h),
              ],
              SizedBox(
                width: double.infinity,
                child: MyButton(
                  title: controller.isEditMode.value ? 'Update' : 'Save',
                  onPress: controller.saveDoctor,
                  color: AppColor.successColor,
                  textColor: AppColor.surfaceColor,
                  suffixIcon: Icon(
                    controller.isEditMode.value ? Icons.update : Icons.save, 
                    color: AppColor.surfaceColor, 
                    size: 16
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
                  child: MyButton(
                    title: 'Cancel',
                    onPress: controller.cancelEdit,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.w(16.w),
              ] else ...[
                Expanded(
                  child: MyButton(
                    title: 'Refresh',
                    onPress: controller.refreshData,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.refresh, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.w(16.w),
              ],
              Expanded(
                child: MyButton(
                  title: controller.isEditMode.value ? 'Update' : 'Save',
                  onPress: controller.saveDoctor,
                  color: AppColor.successColor,
                  textColor: AppColor.surfaceColor,
                  suffixIcon: Icon(
                    controller.isEditMode.value ? Icons.update : Icons.save, 
                    color: AppColor.surfaceColor, 
                    size: 16
                  ),
                ),
              ),
            ],
          ));
        }
      },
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
      child: Row(
        children: [
          Expanded(
            child: MyTextField(
              controller: controller.searchController,
              labelText: 'Search Doctors',
              hintText: 'Search by name, department, or specialization',
              prefixIcon: Icon(Icons.search, color: AppColor.primaryLight, size: 20),
            ),
          ),
          Spacing.w(12.w),
          IconButton(
            onPressed: controller.clearSearch,
            icon: Icon(
              Icons.clear,
              color: AppColor.textTertiary,
            ),
            tooltip: 'Clear Search',
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorList() {
    if (controller.filteredDoctorList.isEmpty) {
      return _buildEmptyState();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        return Container(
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
              Container(
                padding: AppPaddings.all(16.w),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: AppRadius.only(topLeft: 12.r, topRight: 12.r),
                ),
                child: isMobile ? _buildMobileHeader() : _buildDesktopHeader(),
              ),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.filteredDoctorList.length,
                separatorBuilder: (context, index) => Divider(
                  color: AppColor.dividerColor,
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  final doctor = controller.filteredDoctorList[index];
                  return isMobile ? _buildMobileDoctorItem(doctor, index + 1) : _buildDesktopDoctorItem(doctor, index + 1);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMobileHeader() {
    return Row(
      children: [
        Text(
          'Doctors',
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
        ),
        const Spacer(),
        Text(
          '${controller.filteredDoctorList.length} found',
          style: MyTextTheme.smallBCN.copyWith(color: AppColor.primaryColor),
        ),
      ],
    );
  }

  Widget _buildDesktopHeader() {
    return Row(
      children: [
        Text(
          '#',
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
        ),
        Spacing.w(16.w),
        Expanded(
          flex: 2,
          child: Text(
            'Name',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
          ),
        ),
        Spacing.w(16.w),
        Expanded(
          flex: 2,
          child: Text(
            'Department',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
          ),
        ),
        Spacing.w(16.w),
        Expanded(
          flex: 2,
          child: Text(
            'Specialization',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
          ),
        ),
        Spacing.w(16.w),
        Text(
          'Action',
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
        ),
      ],
    );
  }

  Widget _buildMobileDoctorItem(DoctorData doctor, int index) {
    return Container(
      padding: AppPaddings.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(12.r),
                ),
                child: Text(
                  '#$index',
                  style: MyTextTheme.smallBCB.copyWith(color: AppColor.primaryColor),
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {
                  controller.editDoctor(doctor);
                },
                icon: Icon(
                  Icons.edit,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                tooltip: 'Edit Doctor',
              ),
            ],
          ),
          Spacing.h(8.h),
          Text(
            doctor.drName?.toUpperCase() ?? '',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
          ),
          if (doctor.doctorRegNo != null) ...[
            Spacing.h(4.h),
            Text(
              'Reg: ${doctor.doctorRegNo}',
              style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
            ),
          ],
          Spacing.h(8.h),
          Row(
            children: [
              Icon(
                Icons.business,
                size: 16.sp,
                color: AppColor.textTertiary,
              ),
              Spacing.w(4.w),
              Expanded(
                child: Text(
                  doctor.depName?.toUpperCase() ?? '',
                  style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
                ),
              ),
            ],
          ),
          Spacing.h(4.h),
          Row(
            children: [
              Icon(
                Icons.medical_services,
                size: 16.sp,
                color: AppColor.textTertiary,
              ),
              Spacing.w(4.w),
              Expanded(
                child: Text(
                  doctor.doctorSpecialization?.toUpperCase() ?? '',
                  style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopDoctorItem(DoctorData doctor, int index) {
    return Container(
      padding: AppPaddings.all(16.w),
      child: Row(
        children: [
          Text(
            '$index',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textSecondary),
          ),
          Spacing.w(16.w),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor.drName?.toUpperCase() ?? '',
                  style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
                ),
                if (doctor.doctorRegNo != null) ...[
                  Spacing.h(4.h),
                  Text(
                    'Reg: ${doctor.doctorRegNo}',
                    style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
                  ),
                ],
              ],
            ),
          ),
          Spacing.w(16.w),
          Expanded(
            flex: 2,
            child: Text(
              doctor.depName?.toUpperCase() ?? '',
              style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
            ),
          ),
          Spacing.w(16.w),
          Expanded(
            flex: 2,
            child: Text(
              doctor.doctorSpecialization?.toUpperCase() ?? '',
              style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
            ),
          ),
          Spacing.w(16.w),
          IconButton(
            onPressed: () {
              controller.editDoctor(doctor);
            },
            icon: Icon(
              Icons.edit,
              color: AppColor.primaryColor,
              size: 20.sp,
            ),
            tooltip: 'Edit Doctor',
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(40.w),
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
          Icon(
            Icons.person_off,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16.h),
          Text(
            'No Doctors Found',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textTertiary),
          ),
          Spacing.h(8.h),
          Text(
            'Add your first doctor using the form above',
            style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
