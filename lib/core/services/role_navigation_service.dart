import 'package:flutter/material.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/routes/app_routes.dart';
import '../enums/user_roles.dart';
import '../permissions/role_permissions.dart';
import '../../app_manager/user_data.dart';

class RoleNavigationService {
  static UserRole getCurrentUserRole() {
    try {
      final loginData = UserData().getLoginData;
      final roleString = loginData.role ?? 'User';
      return UserRoleExtension.fromString(roleString);
    } catch (e) {
      return UserRole.user; // Default to user role if error
    }
  }

  static List<NavigationItem> getNavigationItems(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return _adminNavigationItems;
      case UserRole.master:
        return _masterNavigationItems;
      case UserRole.account:
        return _accountNavigationItems;
      case UserRole.hr:
        return _hrNavigationItems;
      case UserRole.storeManagement:
        return _storeNavigationItems;
      case UserRole.pharmacy:
        return _pharmacyNavigationItems;
      case UserRole.receptionist:
        return _receptionistNavigationItems;
      case UserRole.user:
        return _userNavigationItems;
    }
  }

  static List<DrawerMenuItem> getDrawerMenuItems(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return _adminDrawerItems;
      case UserRole.master:
        return _masterDrawerItems;
      case UserRole.account:
        return _accountDrawerItems;
      case UserRole.hr:
        return _hrDrawerItems;
      case UserRole.storeManagement:
        return _storeDrawerItems;
      case UserRole.pharmacy:
        return _pharmacyDrawerItems;
      case UserRole.receptionist:
        return _receptionistDrawerItems;
      case UserRole.user:
        return _userDrawerItems;
    }
  }

  // Admin navigation items
  static const List<NavigationItem> _adminNavigationItems = [
    NavigationItem('Dashboard', Icons.dashboard, '/admin_dashboard'),
    NavigationItem('Users', Icons.people, '/user_management'),
    NavigationItem('Roles', Icons.security, '/role_management'),
    NavigationItem('Settings', Icons.settings, '/system_settings'),
    NavigationItem('Reports', Icons.analytics, '/admin_reports'),
  ];

  // Master navigation items
  static const List<NavigationItem> _masterNavigationItems = [
    NavigationItem('Dashboard', Icons.dashboard, '/master_dashboard'),
    NavigationItem('Patients', Icons.people, '/patients'),
    NavigationItem('Staff', Icons.group, '/staff'),
    NavigationItem('Reports', Icons.analytics, '/master_reports'),
  ];

  // Account navigation items
  static const List<NavigationItem> _accountNavigationItems = [
    NavigationItem('Dashboard', Icons.dashboard, '/account_dashboard'),
    NavigationItem('Billing', Icons.receipt, '/billing'),
    NavigationItem('Payments', Icons.payment, '/payments'),
    NavigationItem('Reports', Icons.analytics, '/financial_reports'),
  ];

  // HR navigation items
  static const List<NavigationItem> _hrNavigationItems = [
    NavigationItem('Dashboard', Icons.dashboard, '/hr_dashboard'),
    NavigationItem('Employees', Icons.person, '/employees'),
    NavigationItem('Attendance', Icons.access_time, '/attendance'),
    NavigationItem('Payroll', Icons.account_balance_wallet, '/payroll'),
  ];

  // Store Management navigation items
  static const List<NavigationItem> _storeNavigationItems = [
    NavigationItem('Dashboard', Icons.dashboard, '/store_dashboard'),
    NavigationItem('Inventory', Icons.inventory, '/inventory'),
    NavigationItem('Pharmacy', Icons.local_pharmacy, '/pharmacy'),
    NavigationItem('Supplies', Icons.medical_services, '/supplies'),
  ];

  // Pharmacy navigation items
  static const List<NavigationItem> _pharmacyNavigationItems = [
    NavigationItem('Dashboard', Icons.dashboard, '/pharmacy_dashboard'),
    NavigationItem('Category Master', Icons.category, '/pharmacy/category-master'),
    NavigationItem('Company Master', Icons.business, '/pharmacy/company-master'),
    NavigationItem('HSN Master', Icons.confirmation_number, '/pharmacy/hsn-master'),
    NavigationItem('Supplier Master', Icons.people, '/pharmacy/supplier-master'),
    NavigationItem('Purchase Invoice', Icons.shopping_cart, '/pharmacy/purchase-invoice'),
    NavigationItem('Purchase Return', Icons.assignment_return, '/pharmacy/purchase-return'),
    NavigationItem('Item Master', Icons.list, '/pharmacy/item-master'),
    NavigationItem('Salt Master', Icons.science, '/pharmacy/salt-master'),
    NavigationItem('Opening Stock', Icons.inventory, '/pharmacy/opening-stock'),
    NavigationItem('Sale Invoice', Icons.point_of_sale, '/pharmacy/sale-invoice'),
    NavigationItem('Sale Return', Icons.assignment_return_outlined, '/pharmacy/sale-return'),
    NavigationItem('Sale Report', Icons.analytics, '/pharmacy/sale-report'),
  ];

  // Receptionist navigation items
  static const List<NavigationItem> _receptionistNavigationItems = [
    NavigationItem('Dashboard', Icons.dashboard, '/receptionist_dashboard'),
    NavigationItem('Appointments', Icons.calendar_today, '/appointments'),
    NavigationItem('Patients', Icons.person_add, AppRoutes.getPatient),
    NavigationItem('Rooms', Icons.bed, '/rooms'),
  ];

  // User navigation items
  static const List<NavigationItem> _userNavigationItems = [
    NavigationItem('Dashboard', Icons.dashboard, '/user_dashboard'),
    NavigationItem('Appointments', Icons.calendar_today, '/my_appointments'),
    NavigationItem('Records', Icons.folder, '/my_records'),
    NavigationItem('Profile', Icons.person, '/profile'),
  ];

  // Admin drawer items
  static const List<DrawerMenuItem> _adminDrawerItems = [
    DrawerMenuItem(
      'System Overview',
      Icons.dashboard,
      '/admin_dashboard',
      AppColor.primaryColor,
    ),
    DrawerMenuItem(
      'User Management',
      Icons.people,
      '/user_management',
      AppColor.successColor,
    ),
    DrawerMenuItem(
      'Role Management',
      Icons.security,
      '/role_management',
      AppColor.warningColor,
    ),
    DrawerMenuItem(
      'System Settings',
      Icons.settings,
      '/system_settings',
      AppColor.errorColor,
    ),
    DrawerMenuItem(
      'Audit Logs',
      Icons.history,
      '/audit_logs',
      AppColor.infoColor,
    ),
    DrawerMenuItem(
      'Backup & Restore',
      Icons.backup,
      '/backup',
      AppColor.mathColor,
    ),
  ];

  // Master drawer items
  static const List<DrawerMenuItem> _masterDrawerItems = [
    DrawerMenuItem(
      'Dashboard',
      Icons.dashboard,
      '/master_dashboard',
      AppColor.primaryColor,
    ),
    DrawerMenuItem(
      'Patient Management',
      Icons.people,
      '/patients',
      AppColor.successColor,
    ),
    DrawerMenuItem(
      'Staff Management',
      Icons.group,
      '/staff',
      AppColor.warningColor,
    ),
    DrawerMenuItem(
      'Appointment Management',
      Icons.calendar_today,
      '/appointments',
      AppColor.infoColor,
    ),
    DrawerMenuItem(
      'Medical Records',
      Icons.folder_shared,
      '/medical_records',
      AppColor.mathColor,
    ),
    DrawerMenuItem(
      'Inventory Management',
      Icons.inventory,
      '/inventory',
      AppColor.errorColor,
    ),
  ];

  // Account drawer items
  static const List<DrawerMenuItem> _accountDrawerItems = [
    DrawerMenuItem(
      'Dashboard',
      Icons.dashboard,
      '/account_dashboard',
      AppColor.primaryColor,
    ),
    DrawerMenuItem(
      'Billing Management',
      Icons.receipt,
      '/billing',
      AppColor.successColor,
    ),
    DrawerMenuItem(
      'Payment Processing',
      Icons.payment,
      '/payments',
      AppColor.warningColor,
    ),
    DrawerMenuItem(
      'Financial Reports',
      Icons.analytics,
      '/financial_reports',
      AppColor.infoColor,
    ),
    DrawerMenuItem(
      'Insurance Claims',
      Icons.security,
      '/insurance',
      AppColor.mathColor,
    ),
    DrawerMenuItem(
      'Revenue Analysis',
      Icons.trending_up,
      '/revenue',
      AppColor.errorColor,
    ),
  ];

  // HR drawer items
  static const List<DrawerMenuItem> _hrDrawerItems = [
    DrawerMenuItem(
      'Dashboard',
      Icons.dashboard,
      '/hr_dashboard',
      AppColor.primaryColor,
    ),
    DrawerMenuItem(
      'Employee Records',
      Icons.person,
      '/employees',
      AppColor.successColor,
    ),
    DrawerMenuItem(
      'Attendance Management',
      Icons.access_time,
      '/attendance',
      AppColor.warningColor,
    ),
    DrawerMenuItem(
      'Leave Management',
      Icons.event_busy,
      '/leave_management',
      AppColor.infoColor,
    ),
    DrawerMenuItem(
      'Payroll Management',
      Icons.account_balance_wallet,
      '/payroll',
      AppColor.mathColor,
    ),
    DrawerMenuItem(
      'Recruitment',
      Icons.person_add,
      '/recruitment',
      AppColor.errorColor,
    ),
  ];

  // Store drawer items
  static const List<DrawerMenuItem> _storeDrawerItems = [
    DrawerMenuItem(
      'Dashboard',
      Icons.dashboard,
      '/store_dashboard',
      AppColor.primaryColor,
    ),
    DrawerMenuItem(
      'Inventory Management',
      Icons.inventory,
      '/inventory',
      AppColor.successColor,
    ),
    DrawerMenuItem(
      'Pharmacy Management',
      Icons.local_pharmacy,
      '/pharmacy',
      AppColor.warningColor,
    ),
    DrawerMenuItem(
      'Medical Supplies',
      Icons.medical_services,
      '/supplies',
      AppColor.infoColor,
    ),
    DrawerMenuItem(
      'Equipment Management',
      Icons.biotech,
      '/equipment',
      AppColor.mathColor,
    ),
    DrawerMenuItem(
      'Purchase Orders',
      Icons.shopping_cart,
      '/purchase_orders',
      AppColor.errorColor,
    ),
  ];

  // Pharmacy drawer items (as per provided UI list)
  static const List<DrawerMenuItem> _pharmacyDrawerItems = [
    DrawerMenuItem('Category Master', Icons.category, '/pharmacy/category-master', AppColor.primaryColor),
    DrawerMenuItem('Company Master', Icons.business, '/pharmacy/company-master', AppColor.successColor),
    DrawerMenuItem('HSN Master', Icons.confirmation_number, '/pharmacy/hsn-master', AppColor.warningColor),
    DrawerMenuItem('Supplier Master', Icons.people, '/pharmacy/supplier-master', AppColor.infoColor),
    DrawerMenuItem('Purchase Invoice', Icons.shopping_cart, '/pharmacy/purchase-invoice', AppColor.mathColor),
    DrawerMenuItem('Purchase Return', Icons.assignment_return, '/pharmacy/purchase-return', AppColor.overdueColor),
    DrawerMenuItem('Item Master', Icons.list, '/pharmacy/item-master', AppColor.primaryColor),
    DrawerMenuItem('Salt Master', Icons.science, '/pharmacy/salt-master', AppColor.successColor),
    DrawerMenuItem('Opening Stock', Icons.inventory, '/pharmacy/opening-stock', AppColor.warningColor),
    DrawerMenuItem('Sale Invoice', Icons.point_of_sale, '/pharmacy/sale-invoice', AppColor.infoColor),
    DrawerMenuItem('Sale Return', Icons.assignment_return_outlined, '/pharmacy/sale-return', AppColor.mathColor),
    DrawerMenuItem('Sale Report', Icons.analytics, '/pharmacy/sale-report', AppColor.errorColor),
  ];

  // Receptionist drawer items
  static const List<DrawerMenuItem> _receptionistDrawerItems = [
    DrawerMenuItem(
      'Dashboard',
      Icons.dashboard,
      '/receptionist_dashboard',
      AppColor.primaryColor,
    ),
    DrawerMenuItem(
      'Appointment Booking',
      Icons.calendar_today,
      '/appointments',
      AppColor.successColor,
    ),
    DrawerMenuItem(
      'Opd Registration',
      Icons.person_add,
      AppRoutes.getPatient,
      AppColor.warningColor,
    ),
    DrawerMenuItem('Room Management', Icons.bed, '/rooms', AppColor.infoColor),
    DrawerMenuItem(
      'Visitor Management',
      Icons.how_to_reg,
      '/visitors',
      AppColor.mathColor,
    ),
    DrawerMenuItem(
      'Queue Management',
      Icons.queue,
      '/queue',
      AppColor.errorColor,
    ),
  ];

  // User drawer items
  static const List<DrawerMenuItem> _userDrawerItems = [
    DrawerMenuItem(
      'Dashboard',
      Icons.dashboard,
      '/user_dashboard',
      AppColor.primaryColor,
    ),
    DrawerMenuItem(
      'My Appointments',
      Icons.calendar_today,
      '/my_appointments',
      AppColor.successColor,
    ),
    DrawerMenuItem(
      'My Medical Records',
      Icons.folder,
      '/my_records',
      AppColor.warningColor,
    ),
    DrawerMenuItem('My Profile', Icons.person, '/profile', AppColor.infoColor),
    DrawerMenuItem(
      'Health Reports',
      Icons.description,
      '/health_reports',
      AppColor.mathColor,
    ),
  ];

  // Navigation handler
  static void navigateToFeature(String route, String feature) {
    final currentRole = getCurrentUserRole();
    String currentFeature = feature.toLowerCase();
    RolePermissions.hasAccess(currentRole, currentFeature);
    // switch (currentFeature) {
    //   case 'Patient Registration':
    //      Get.toNamed(AppRoutes.getPatient);
    //     break;
    //   case 'account':

    // }

    // if (RolePermissions.hasAccess(currentRole, feature)) {
    //   Get.toNamed(route);
    // } else {
    //   Get.snackbar(
    //     'Access Denied',
    //     'You do not have permission to access this feature.',
    //     snackPosition: SnackPosition.BOTTOM,
    //     backgroundColor: AppColor.errorColor,
    //     colorText: AppColor.surfaceColor,
    //     duration: const Duration(seconds: 3),
    //   );
    // }
  }
}

class NavigationItem {
  final String title;
  final IconData icon;
  final String route;

  const NavigationItem(this.title, this.icon, this.route);
}

class DrawerMenuItem {
  final String title;
  final IconData icon;
  final String route;
  final Color color;

  const DrawerMenuItem(this.title, this.icon, this.route, this.color);
}
