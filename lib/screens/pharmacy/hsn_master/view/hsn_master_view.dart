import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/hsn_model.dart';
import 'package:lottie/lottie.dart';
import '../controller/hsn_master_controller.dart';

class HsnMasterView extends BasePage<HsnMasterController> {
  const HsnMasterView({super.key});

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
      title: Text(
        'HSN Master',
        style: MyTextTheme.largeBCB.copyWith(color: AppColor.surfaceColor),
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/Heartbeat Lottie Animation.json',
            width: 200.w,
            height: 200.h,
          ),
          Spacing.h(16),
          Text(
            'Loading HSN data...',
            style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return SingleChildScrollView(
      padding: AppPaddings.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStatsCards(),
          Spacing.h(24),
          _buildAddHsnForm(),
          Spacing.h(24),
          _buildSearchSection(),
          Spacing.h(16),
          _buildHsnList(),
        ],
      ),
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Total HSN',
            '${controller.hsnList.length}',
            Icons.confirmation_number,
            AppColor.primaryColor,
          ),
        ),
        Spacing.w(12),
        Expanded(
          child: _buildStatCard(
            'Showing',
            '${controller.filteredHsnList.length}',
            Icons.visibility,
            AppColor.successColor,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        border: Border.all(color: color.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20.sp),
              Spacing.w(8),
              Expanded(
                child: Text(
                  title,
                  style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
                ),
              ),
            ],
          ),
          Spacing.h(8),
          Text(
            value,
            style: MyTextTheme.largeBCB.copyWith(color: color),
          ),
        ],
      ),
    );
  }

  Widget _buildAddHsnForm() {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add New HSN',
              style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
            ),
            Spacing.h(16),
            MyTextField(
              controller: controller.hsnCodeController,
              headerText: 'HSN/SAC No',
              hintText: 'e.g., 23232, 555',
              prefixIcon: Icon(Icons.confirmation_number, color: AppColor.primaryColor),
              validator: controller.validateHsnCode,
            ),
            Spacing.h(16),
            MyTextField(
              controller: controller.hsnNameController,
              headerText: 'HSN Name',
              hintText: 'e.g., Pharmaceutical Products',
              prefixIcon: Icon(Icons.description, color: AppColor.primaryColor),
              validator: controller.validateHsnName,
            ),
            Spacing.h(16),
            MyTextField(
              controller: controller.hsnShortNameController,
              headerText: 'HSN Short Name',
              hintText: 'e.g., Pharma',
              prefixIcon: Icon(Icons.short_text, color: AppColor.primaryColor),
              validator: controller.validateHsnShortName,
            ),
            Spacing.h(20),
            Row(
              children: [
                Expanded(
                  child: MyElevatedButton(
                    text: 'Refresh',
                    onPressed: controller.refreshData,
                    backgroundColor: AppColor.textSecondary,
                    textColor: AppColor.surfaceColor,
                    icon: Icon(Icons.refresh, color: AppColor.surfaceColor, size: 20),
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: MyElevatedButton(
                    text: 'Save',
                    onPressed: controller.saveHsnData,
                    backgroundColor: AppColor.successColor,
                    textColor: AppColor.surfaceColor,
                    icon: Icon(Icons.save, color: AppColor.surfaceColor, size: 20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search HSN',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(12),
          MyTextField(
            controller: controller.searchController,
            hintText: 'Search by HSN code, name, or short name...',
            prefixIcon: Icon(Icons.search, color: AppColor.primaryColor),
            suffixIcon: controller.searchQuery.isNotEmpty
                ? IconButton(
                    onPressed: controller.clearSearch,
                    icon: Icon(Icons.clear, color: AppColor.textSecondary),
                  )
                : null,
          ),
          if (controller.searchQuery.isNotEmpty) ...[
            Spacing.h(8),
            Text(
              '${controller.filteredHsnList.length} HSN records found',
              style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHsnList() {
    if (controller.filteredHsnList.isEmpty) {
      return _buildEmptyState();
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: AppPaddings.all(16),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.only(topLeft: 12, topRight: 12),
            ),
            child: Row(
              children: [
                Text(
                  '#',
                  style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                ),
                Spacing.w(16),
                Expanded(
                  flex: 2,
                  child: Text(
                    'HSN No.',
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    'HSN Name',
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Short Name',
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                  ),
                ),
              ],
            ),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.filteredHsnList.length,
            separatorBuilder: (context, index) => Divider(
              color: AppColor.dividerColor,
              height: 1,
            ),
            itemBuilder: (context, index) {
              final hsn = controller.filteredHsnList[index];
              return _buildHsnItem(hsn, index + 1);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHsnItem(HsnData hsn, int index) {
    return Container(
      padding: AppPaddings.all(16),
      child: Row(
        children: [
          Container(
            width: 24.w,
            height: 24.h,
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(12),
            ),
            child: Center(
              child: Text(
                '$index',
                style: MyTextTheme.smallBCB.copyWith(color: AppColor.primaryColor),
              ),
            ),
          ),
          Spacing.w(16),
          Expanded(
            flex: 2,
            child: Text(
              hsn.hsnCodeString ?? '',
              style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textPrimary),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              hsn.hsnNameString ?? 'N/A',
              style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textPrimary),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              hsn.hsnShortNameString ?? '',
              style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(40),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            Icons.confirmation_number_outlined,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16),
          Text(
            controller.searchQuery.isNotEmpty
                ? 'No HSN records found'
                : 'No HSN records available',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textSecondary),
          ),
          Spacing.h(8),
          Text(
            controller.searchQuery.isNotEmpty
                ? 'Try adjusting your search terms'
                : 'Add your first HSN record using the form above',
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
