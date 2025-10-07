import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/medicine_category_model.dart';
import 'package:lottie/lottie.dart';
import '../controller/category_master_controller.dart';

class CategoryMasterView extends BasePage<CategoryMasterController> {
  const CategoryMasterView({super.key});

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
        'Category Master',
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
            'Loading categories...',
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
          _buildAddCategoryForm(),
          Spacing.h(24),
          _buildSearchSection(),
          Spacing.h(16),
          _buildCategoriesList(),
        ],
      ),
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Total Categories',
            '${controller.categoryList.length}',
            Icons.category,
            AppColor.primaryColor,
          ),
        ),
        Spacing.w(12),
        Expanded(
          child: _buildStatCard(
            'Showing',
            '${controller.filteredCategoryList.length}',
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

  Widget _buildAddCategoryForm() {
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
              'Add New Category',
              style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
            ),
            Spacing.h(16),
            MyTextField(
              controller: controller.categoryNameController,
              headerText: 'Category Name',
              hintText: 'e.g., Antibiotics, Analgesics',
              prefixIcon: Icon(Icons.category, color: AppColor.primaryColor),
              validator: controller.validateCategoryName,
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
                    onPressed: controller.saveCategory,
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
            'Search Categories',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(12),
          MyTextField(
            controller: controller.searchController,
            hintText: 'Search by category name...',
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
              '${controller.filteredCategoryList.length} categories found',
              style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCategoriesList() {
    if (controller.filteredCategoryList.isEmpty) {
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
                  child: Text(
                    'Category Name',
                    style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                  ),
                ),
              ],
            ),
          ),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.filteredCategoryList.length,
            separatorBuilder: (context, index) => Divider(
              color: AppColor.dividerColor,
              height: 1,
            ),
            itemBuilder: (context, index) {
              final category = controller.filteredCategoryList[index];
              return _buildCategoryItem(category, index + 1);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(MedicineCategoryData category, int index) {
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
            child: Row(
              children: [
                Container(
                  width: 8.w,
                  height: 8.h,
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius: AppRadius.all(4),
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: Text(
                    category.categoryName ?? '',
                    style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textPrimary),
                  ),
                ),
              ],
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
            Icons.category_outlined,
            size: 64.sp,
            color: AppColor.textTertiary,
          ),
          Spacing.h(16),
          Text(
            controller.searchQuery.isNotEmpty
                ? 'No categories found'
                : 'No categories available',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textSecondary),
          ),
          Spacing.h(8),
          Text(
            controller.searchQuery.isNotEmpty
                ? 'Try adjusting your search terms'
                : 'Add your first category using the form above',
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textTertiary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
