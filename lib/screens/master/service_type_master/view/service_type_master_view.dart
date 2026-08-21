import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/service_type_master_model.dart';
import '../controller/service_type_master_controller.dart';

class ServiceTypeMasterView extends BasePage<ServiceTypeMasterController> {
  const ServiceTypeMasterView({super.key});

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
            Icons.category,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Service Type Master',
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


  Widget _buildMobileLayout(ServiceTypeMasterController controller) {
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

  Widget _buildDesktopLayout(ServiceTypeMasterController controller) {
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

  Widget _buildForm(ServiceTypeMasterController controller) {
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

  Widget _buildFormHeader(ServiceTypeMasterController controller) {
    return Row(
      children: [
        Icon(
          Icons.category,
          color: AppColor.primaryColor,
          size: 24.sp,
        ),
        Spacing.w(12.w),
        Text(
          'Service Type Master',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
      ],
    );
  }

  Widget _buildFormFields(ServiceTypeMasterController controller) {
    return Column(
      children: [
        // Service Type Name
        MyTextField(
          controller: controller.serviceTypeNameController,
          labelText: 'Service Type Name',
          hintText: 'Enter Service Type Name',
          prefixIcon: Icon(Icons.category, color: AppColor.primaryLight, size: 20),
          validator: controller.validateServiceTypeName,
        ),
        Spacing.h(16.h),
        // Description
        MyTextField(
          controller: controller.descriptionController,
          labelText: 'Description',
          hintText: 'Short description',
          prefixIcon: Icon(Icons.description, color: AppColor.primaryLight, size: 20),
          maxLine: 3,
          validator: controller.validateDescription,
        ),
      ],
    );
  }

  Widget _buildActionButtons(ServiceTypeMasterController controller) {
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
                  onPress: controller.saveServiceTypeMaster,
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
                  onPress: controller.saveServiceTypeMaster,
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

  Widget _buildMobileList(ServiceTypeMasterController controller) {
    return Column(
      children: [
        _buildListHeader(controller),
        Spacing.h(16.h),
        _buildMobileServiceTypeList(controller),
      ],
    );
  }

  Widget _buildDesktopList(ServiceTypeMasterController controller) {
    return Column(
      children: [
        _buildListHeader(controller),
        Spacing.h(16.h),
        _buildDesktopServiceTypeList(controller),
      ],
    );
  }

  Widget _buildListHeader(ServiceTypeMasterController controller) {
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
                      'Service Type List',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                    ),
                  ],
                ),
                Spacing.h(12.h),
                MyTextField(
                  controller: controller.searchController,
                  hintText: 'Search service types...',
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
                  'Service Type List',
                  style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                ),
                const Spacer(),
                // Search field with flexible width
                Flexible(
                  child: SizedBox(
                    width: 300.w,
                    child: MyTextField(
                      controller: controller.searchController,
                      hintText: 'Search service types...',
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

  Widget _buildMobileServiceTypeList(ServiceTypeMasterController controller) {
    return Obx(() => controller.filteredServiceTypeMasterList.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.filteredServiceTypeMasterList.length,
            itemBuilder: (context, index) {
              final serviceType = controller.filteredServiceTypeMasterList[index];
              return _buildMobileServiceTypeCard(serviceType, controller);
            },
          ));
  }

  Widget _buildDesktopServiceTypeList(ServiceTypeMasterController controller) {
    return Obx(() => controller.filteredServiceTypeMasterList.isEmpty
        ? _buildEmptyState()
        : _buildServiceTypeTable(controller));
  }

  Widget _buildMobileServiceTypeCard(ServiceTypeMasterData serviceType, ServiceTypeMasterController controller) {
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
          onTap: () => controller.editServiceType(serviceType),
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
                        Icons.category,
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
                            serviceType.serviceTypeName ?? '',
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Spacing.h(4.h),
                          Text(
                            'Service Type',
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
                Container(
                  width: double.infinity,
                  padding: AppPaddings.all(12.w),
                  decoration: BoxDecoration(
                    color: AppColor.scaffoldBackground,
                    borderRadius: AppRadius.all(8.r),
                    border: Border.all(color: AppColor.borderColor.withOpacity(0.2)),
                  ),
                  child: Text(
                    serviceType.description ?? '',
                    style: MyTextTheme.smallBCN.copyWith(
                      color: AppColor.textSecondary,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildServiceTypeTable(ServiceTypeMasterController controller) {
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
                      'Service Type Name',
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
                      Icons.description,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Description',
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
          rows: controller.filteredServiceTypeMasterList.map((serviceType) {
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
                      onPressed: () => controller.editServiceType(serviceType),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          serviceType.serviceTypeName ?? '',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacing.h(4.h),
                        Text(
                          'Service Type',
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.textTertiary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    constraints: BoxConstraints(maxWidth: 300.w),
                    child: Text(
                      serviceType.description ?? '',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textSecondary,
                        height: 1.4,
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
              Icons.category_outlined,
              size: 48.sp,
              color: AppColor.primaryColor,
            ),
          ),
          Spacing.h(24.h),
          Text(
            'No Service Types Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add your first service type to get started',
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
                  'Start by adding a service type above',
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
