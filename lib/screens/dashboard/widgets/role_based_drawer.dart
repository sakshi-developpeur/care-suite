import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/value/dimension.dart';
import '../../../core/enums/user_roles.dart';
import '../../../core/services/role_navigation_service.dart';
import '../../../app_manager/user_data.dart';

class RoleBasedDrawer extends StatelessWidget {
  const RoleBasedDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRole = RoleNavigationService.getCurrentUserRole();
    final drawerItems = RoleNavigationService.getDrawerMenuItems(currentRole);
    final loginData = UserData().getLoginData;

    return Drawer(
      backgroundColor: AppColor.surfaceColor,
      child: Column(
        children: [
          _buildDrawerHeader(loginData, currentRole),
          Expanded(
            child: ListView.builder(
              padding: AppPaddings.symmetric(v: 8),
              itemCount: drawerItems.length,
              itemBuilder: (context, index) {
                final item = drawerItems[index];
                return _buildDrawerItem(item);
              },
            ),
          ),
          _buildDrawerFooter(),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader(dynamic loginData, UserRole role) {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColor.primaryColor, AppColor.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60.sp,
              height: 60.sp,
              decoration: BoxDecoration(
                color: AppColor.surfaceColor.withOpacity(0.2),
                borderRadius: AppRadius.all(30),
                border: Border.all(
                  color: AppColor.surfaceColor.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                _getRoleIcon(role),
                color: AppColor.surfaceColor,
                size: 30.sp,
              ),
            ),
            Spacing.h(12),
            Text(
              loginData.name ?? 'User',
              style: MyTextTheme.largeBCB.copyWith(
                color: AppColor.surfaceColor,
              ),
            ),
            Spacing.h(4),
            Text(
              loginData.email ?? '',
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.surfaceColor.withOpacity(0.8),
              ),
            ),
            Spacing.h(8),
            Container(
              padding: AppPaddings.symmetric(h: 12, v: 6),
              decoration: BoxDecoration(
                color: AppColor.surfaceColor.withOpacity(0.2),
                borderRadius: AppRadius.all(12),
              ),
              child: Text(
                role.displayName,
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.surfaceColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(DrawerMenuItem item) {
    return Container(
      margin: AppPaddings.symmetric(h: 12, v: 4),
      child: ListTile(
        leading: Container(
          padding: AppPaddings.all(8),
          decoration: BoxDecoration(
            color: item.color.withOpacity(0.1),
            borderRadius: AppRadius.all(8),
          ),
          child: Icon(item.icon, color: item.color, size: 20.sp),
        ),
        title: Text(
          item.title,
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: AppColor.textTertiary,
          size: 16.sp,
        ),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(12)),
        onTap: () {
          Get.back(); // Close drawer
          Get.toNamed(item.route);
        },
      ),
    );
  }

  Widget _buildDrawerFooter() {
    return Container(
      padding: AppPaddings.all(16),
      child: Column(
        children: [
          Divider(color: AppColor.dividerColor),
          Spacing.h(8),
          ListTile(
            leading: Container(
              padding: AppPaddings.all(8),
              decoration: BoxDecoration(
                color: AppColor.errorColor.withOpacity(0.1),
                borderRadius: AppRadius.all(8),
              ),
              child: Icon(
                Icons.logout,
                color: AppColor.errorColor,
                size: 20.sp,
              ),
            ),
            title: Text(
              'Logout',
              style: MyTextTheme.mediumBCB.copyWith(color: AppColor.errorColor),
            ),
            onTap: () {
              _showLogoutDialog();
            },
          ),
          Spacing.h(8),
          Text(
            'HMS v1.0.0',
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textTertiary),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppColor.surfaceColor,
        title: Text(
          'Logout',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        content: Text(
          'Are you sure you want to logout?',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textTertiary,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              UserData().removeUserData();
            },
            child: Text(
              'Logout',
              style: MyTextTheme.mediumBCB.copyWith(color: AppColor.errorColor),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getRoleIcon(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return Icons.admin_panel_settings;
      case UserRole.master:
        return Icons.supervisor_account;
      case UserRole.account:
        return Icons.account_balance;
      case UserRole.hr:
        return Icons.people;
      case UserRole.storeManagement:
        return Icons.store;
      case UserRole.pharmacy:
        return Icons.local_pharmacy;
      case UserRole.receptionist:
        return Icons.desk;
      case UserRole.user:
        return Icons.person;
      case UserRole.diagnostics:
        return Icons.science;
    }
  }
}
