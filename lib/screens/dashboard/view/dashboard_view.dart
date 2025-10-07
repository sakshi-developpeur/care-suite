import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import '../controller/dashboard_controller.dart';
import '../widgets/role_based_drawer.dart';

class DashboardView extends BasePage<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const RoleBasedDrawer(),
      appBar: AppBar(
        title: Obx(
          () => Text(
            '${controller.roleDisplayName.value} Dashboard',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.surfaceColor),
          ),
        ),
        backgroundColor: AppColor.primaryColor,
        foregroundColor: AppColor.surfaceColor,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: controller.logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: _buildRoleBasedDashboard(),
    );
  }

  Widget _buildRoleBasedDashboard() {
    return SingleChildScrollView(
      padding: AppPaddings.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeCard(),
          Spacing.h(24),
          _buildRoleBasedActions(),
          Spacing.h(24),
          _buildRoleBasedStatistics(),
          Spacing.h(24),
          _buildRecentActivities(),
        ],
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColor.primaryColor, AppColor.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.waving_hand,
                color: AppColor.surfaceColor,
                size: 28.sp,
              ),
              Spacing.w(12),
              Text(
                'Welcome Back!',
                style: MyTextTheme.veryLargeBCB.copyWith(
                  color: AppColor.surfaceColor,
                ),
              ),
            ],
          ),
          Spacing.h(8),
          Obx(
            () => Text(
              controller.userName.value,
              style: MyTextTheme.largeBCB.copyWith(
                color: AppColor.surfaceColor.withOpacity(0.9),
              ),
            ),
          ),
          Spacing.h(4),
          Obx(
            () => Text(
              controller.userEmail.value,
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.surfaceColor.withOpacity(0.8),
              ),
            ),
          ),
          Spacing.h(8),
          Obx(
            () => Container(
              padding: AppPaddings.symmetric(h: 12, v: 6),
              decoration: BoxDecoration(
                color: AppColor.surfaceColor.withOpacity(0.2),
                borderRadius: AppRadius.all(12),
              ),
              child: Text(
                'Role: ${controller.roleDisplayName.value}',
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.surfaceColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleBasedActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: MyTextTheme.veryLargeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        Obx(
          () => GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.2,
            ),
            itemCount: controller.dashboardCards.length,
            itemBuilder: (context, index) {
              final card = controller.dashboardCards[index];
              return _buildActionCard(
                card.title,
                card.icon,
                card.color,
                () => controller.navigateToFeature(
                  '/${card.feature}',
                  card.feature,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: AppRadius.all(12),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: AppPaddings.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: AppRadius.all(12),
              ),
              child: Icon(icon, color: color, size: 32.sp),
            ),
            Spacing.h(12),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleBasedStatistics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Statistics',
          style: MyTextTheme.veryLargeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        Obx(() {
          final stats = controller.getRoleBasedStats();
          final statsList = stats.entries.toList();

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.5,
            ),
            itemCount: statsList.length,
            itemBuilder: (context, index) {
              final stat = statsList[index];
              return _buildStatCard(
                stat.key,
                stat.value,
                _getStatIcon(index),
                _getStatColor(index),
              );
            },
          );
        }),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 24.sp),
              Text(
                value,
                style: MyTextTheme.veryLargeBCB.copyWith(color: color),
              ),
            ],
          ),
          Spacing.h(8),
          Text(
            title,
            style: MyTextTheme.smallBCB.copyWith(color: AppColor.textTertiary),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivities() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activities',
          style: MyTextTheme.veryLargeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        Container(
          padding: AppPaddings.all(16),
          decoration: BoxDecoration(
            color: AppColor.surfaceColor,
            borderRadius: AppRadius.all(12),
            boxShadow: [
              BoxShadow(
                color: AppColor.shadowColor.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildActivityItem(
                'System updated successfully',
                'Version 1.2.0 deployed',
                '5 minutes ago',
                Icons.system_update,
                AppColor.successColor,
              ),
              Divider(height: 20.h),
              _buildActivityItem(
                'New user registered',
                'Dr. Sarah Wilson joined',
                '15 minutes ago',
                Icons.person_add,
                AppColor.primaryColor,
              ),
              Divider(height: 20.h),
              _buildActivityItem(
                'Backup completed',
                'Daily backup successful',
                '2 hours ago',
                Icons.backup,
                AppColor.infoColor,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivityItem(
    String title,
    String subtitle,
    String time,
    IconData icon,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          padding: AppPaddings.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: AppRadius.all(8),
          ),
          child: Icon(icon, color: color, size: 20.sp),
        ),
        Spacing.w(12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
              Spacing.h(2),
              Text(
                subtitle,
                style: MyTextTheme.smallBCN.copyWith(
                  color: AppColor.textTertiary,
                ),
              ),
            ],
          ),
        ),
        Text(
          time,
          style: MyTextTheme.smallBCN.copyWith(color: AppColor.textHint),
        ),
      ],
    );
  }

  IconData _getStatIcon(int index) {
    const icons = [
      Icons.analytics,
      Icons.trending_up,
      Icons.people,
      Icons.assignment,
    ];
    return icons[index % icons.length];
  }

  Color _getStatColor(int index) {
    const colors = [
      AppColor.primaryColor,
      AppColor.successColor,
      AppColor.warningColor,
      AppColor.errorColor,
    ];
    return colors[index % colors.length];
  }
}
