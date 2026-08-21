import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/service_master_model.dart';
import 'package:hms/data_model/service_type_master_model.dart';
import '../controller/service_master_controller.dart';

class ServiceMasterView extends BasePage<ServiceMasterController> {
  const ServiceMasterView({super.key});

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
            Icons.room_service,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Service Master',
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
          icon: Icon(
            Icons.refresh,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingView() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildMainContent() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return _buildMobileLayout(controller);
        } else {
          return _buildDesktopLayout(controller);
        }
      },
    );
  }

  Widget _buildMobileLayout(ServiceMasterController controller) {
    return SingleChildScrollView(
      padding: AppPaddings.all(16.w),
      child: Column(
        children: [
          _buildForm(controller),
          Spacing.h(24.h),
          _buildMobileList(controller),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(ServiceMasterController controller) {
    return Padding(
      padding: AppPaddings.all(24.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Form Section
          Expanded(
            flex: 1,
            child: _buildForm(controller),
          ),
          Spacing.w(24.w),
          // List Section
          Expanded(
            flex: 2,
            child: _buildDesktopList(controller),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(ServiceMasterController controller) {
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
            _buildFormHeader(controller),
            Spacing.h(20.h),
            _buildFormFields(controller),
            Spacing.h(24.h),
            _buildActionButtons(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildFormHeader(ServiceMasterController controller) {
    return Row(
      children: [
        Icon(
          Icons.room_service,
          color: AppColor.primaryColor,
          size: 24.sp,
        ),
        Spacing.w(12.w),
        Text(
          'Service Master',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
      ],
    );
  }

  Widget _buildFormFields(ServiceMasterController controller) {
    return Column(
      children: [
        // Service Type Dropdown
        Obx(() => DropdownButtonFormField<String>(
          value: controller.selectedServiceType.value.isEmpty ? null : controller.selectedServiceType.value,
          decoration: InputDecoration(
            labelText: 'Service Type',
            hintText: 'Select service type',
            prefixIcon: Icon(Icons.category, color: AppColor.primaryLight, size: 20),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColor.primaryColor, width: 2),
            ),
          ),
          items: controller.serviceTypeList.map((ServiceTypeMasterData serviceType) {
            return DropdownMenuItem<String>(
              value: serviceType.serviceTypeName,
              child: Text(serviceType.serviceTypeName ?? ''),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              controller.selectedServiceType.value = newValue;
            }
          },
          validator: controller.validateServiceType,
        )),
        Spacing.h(16.h),
        // Service Name
        MyTextField(
          controller: controller.serviceNameController,
          labelText: 'Service Name',
          hintText: 'Enter service name',
          prefixIcon: Icon(Icons.room_service, color: AppColor.primaryLight, size: 20),
          validator: controller.validateServiceName,
        ),
        Spacing.h(16.h),
        // Service Rate
        MyTextField(
          controller: controller.serviceRateController,
          labelText: 'Service Rate',
          hintText: '0',
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryLight, size: 20),
          keyboardType: TextInputType.number,
          validator: controller.validateServiceRate,
        ),
        Spacing.h(16.h),
        // Remark
        MyTextField(
          controller: controller.remarkController,
          labelText: 'Remark',
          hintText: 'Enter remark (optional)',
          prefixIcon: Icon(Icons.note, color: AppColor.primaryLight, size: 20),
          maxLine: 2,
        ),
      ],
    );
  }

  Widget _buildActionButtons(ServiceMasterController controller) {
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
                  onPress: controller.saveServiceMaster,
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
                  onPress: controller.saveServiceMaster,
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

  Widget _buildMobileList(ServiceMasterController controller) {
    return Column(
      children: [
        _buildListHeader(controller),
        Spacing.h(16.h),
        _buildMobileServiceList(controller),
      ],
    );
  }

  Widget _buildDesktopList(ServiceMasterController controller) {
    return Column(
      children: [
        _buildListHeader(controller),
        Spacing.h(16.h),
        _buildDesktopServiceList(controller),
      ],
    );
  }

  Widget _buildListHeader(ServiceMasterController controller) {
    return Container(
      padding: AppPaddings.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.1),
        borderRadius: AppRadius.all(8.r),
        border: Border.all(color: AppColor.primaryColor.withOpacity(0.2)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 600;
          
          if (isMobile) {
            return Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.list_alt,
                      color: AppColor.primaryColor,
                      size: 20.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Service List',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                    ),
                  ],
                ),
                Spacing.h(12.h),
                MyTextField(
                  controller: controller.searchController,
                  hintText: 'Search services...',
                  prefixIcon: Icon(Icons.search, color: AppColor.textTertiary, size: 16),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.clear, color: AppColor.textTertiary, size: 16),
                    onPressed: controller.clearSearch,
                  ),
                ),
              ],
            );
          } else {
            return Row(
              children: [
                Icon(
                  Icons.list_alt,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Service List',
                  style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                ),
                const Spacer(),
                // Search field with flexible width
                Flexible(
                  child: SizedBox(
                    width: 300.w,
                    child: MyTextField(
                      controller: controller.searchController,
                      hintText: 'Search services...',
                      prefixIcon: Icon(Icons.search, color: AppColor.textTertiary, size: 16),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.clear, color: AppColor.textTertiary, size: 16),
                        onPressed: controller.clearSearch,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildMobileServiceList(ServiceMasterController controller) {
    return Obx(() => controller.filteredServiceMasterList.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.filteredServiceMasterList.length,
            itemBuilder: (context, index) {
              final service = controller.filteredServiceMasterList[index];
              return _buildMobileServiceCard(service, controller);
            },
          ));
  }

  Widget _buildDesktopServiceList(ServiceMasterController controller) {
    return Obx(() => controller.filteredServiceMasterList.isEmpty
        ? _buildEmptyState()
        : _buildServiceTable(controller));
  }

  Widget _buildMobileServiceCard(ServiceMasterData service, ServiceMasterController controller) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(color: AppColor.borderColor.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.08),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadius.all(12.r),
          onTap: () => controller.editService(service),
          child: Padding(
            padding: AppPaddings.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: AppPaddings.all(8.w),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        borderRadius: AppRadius.all(8.r),
                      ),
                      child: Icon(
                        Icons.room_service,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                    ),
                    Spacing.w(12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.serviceName ?? '',
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Spacing.h(4.h),
                          Text(
                            service.serviceTypeName ?? '',
                            style: MyTextTheme.smallBCN.copyWith(
                              color: AppColor.textTertiary,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: AppPaddings.all(6.w),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        borderRadius: AppRadius.all(6.r),
                      ),
                      child: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 16.sp,
                      ),
                    ),
                  ],
                ),
                Spacing.h(12.h),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: AppPaddings.all(8.w),
                        decoration: BoxDecoration(
                          color: AppColor.successColor.withOpacity(0.1),
                          borderRadius: AppRadius.all(6.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.currency_rupee,
                              color: AppColor.successColor,
                              size: 14.sp,
                            ),
                            Spacing.w(4.w),
                            Text(
                              '₹${service.serviceRate?.toStringAsFixed(0) ?? '0'}',
                              style: MyTextTheme.smallBCB.copyWith(
                                color: AppColor.successColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Spacing.w(8.w),
                    if (service.remark?.isNotEmpty == true)
                      Expanded(
                        child: Container(
                          padding: AppPaddings.all(8.w),
                          decoration: BoxDecoration(
                            color: AppColor.scaffoldBackground,
                            borderRadius: AppRadius.all(6.r),
                            border: Border.all(color: AppColor.borderColor.withOpacity(0.2)),
                          ),
                          child: Text(
                            service.remark ?? '',
                            style: MyTextTheme.smallBCN.copyWith(
                              color: AppColor.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildServiceTable(ServiceMasterController controller) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(color: AppColor.borderColor.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.05),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: MaterialStateProperty.all(AppColor.primaryColor.withOpacity(0.05)),
          headingRowHeight: 56.h,
          dataRowHeight: 64.h,
          horizontalMargin: 16.w,
          columnSpacing: 24.w,
          columns: [
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.edit,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Action',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.category,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Service Type',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.room_service,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Service Name',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.currency_rupee,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Service Rate',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.note,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Remark',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          rows: controller.filteredServiceMasterList.map((service) {
            return DataRow(
              cells: [
                DataCell(
                  Container(
                    padding: AppPaddings.all(8.w),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.1),
                      borderRadius: AppRadius.all(8.r),
                    ),
                    child: IconButton(
                      onPressed: () => controller.editService(service),
                      icon: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 18.sp,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Text(
                      service.serviceTypeName ?? '',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Text(
                      service.serviceName ?? '',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.currency_rupee,
                          color: AppColor.successColor,
                          size: 14.sp,
                        ),
                        Spacing.w(4.w),
                        Text(
                          '${service.serviceRate?.toStringAsFixed(0) ?? '0'}',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.successColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    constraints: BoxConstraints(maxWidth: 200.w),
                    child: Text(
                      service.remark?.isEmpty == true ? '-' : service.remark ?? '',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: service.remark?.isEmpty == true ? AppColor.textTertiary : AppColor.textSecondary,
                        fontStyle: service.remark?.isEmpty == true ? FontStyle.italic : FontStyle.normal,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(40.w),
      child: Column(
        children: [
          Container(
            padding: AppPaddings.all(24.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(50.r),
            ),
            child: Icon(
              Icons.room_service_outlined,
              size: 48.sp,
              color: AppColor.primaryColor,
            ),
          ),
          Spacing.h(24.h),
          Text(
            'No Services Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add your first service to get started',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          Spacing.h(24.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(20.r),
              border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.add,
                  color: AppColor.primaryColor,
                  size: 16.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Start by adding a service above',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
