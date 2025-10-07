import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/routes/app_routes.dart';
import '../enums/user_roles.dart';

class RolePermissions {
  static bool hasAccess(UserRole userRole, String feature) {
    print('Checking access for $userRole to $feature');
    switch (userRole) {
      case UserRole.admin:
        // Admin has access to everything
        if (feature == 'patients registration') {
          Get.toNamed(AppRoutes.getPatient);
          return true;
        }
        return true;

      case UserRole.master:
        return _masterPermissions.contains(feature);

      case UserRole.account:
        return _accountPermissions.contains(feature);

      case UserRole.hr:
        return _hrPermissions.contains(feature);

      case UserRole.storeManagement:
        return _storeManagementPermissions.contains(feature);

      case UserRole.pharmacy:
        return _pharmacyPermissions.contains(feature);

      case UserRole.receptionist:
        if (feature == 'patient_registration') {
          Get.toNamed(AppRoutes.getPatient);
          return true;
        }
        if (feature == 'ipd_registration') {
          Get.toNamed(AppRoutes.ipdRegistration);
          return true;
        }
        return _receptionistPermissions.contains(feature);

      case UserRole.user:
        return _userPermissions.contains(feature);
    }
  }

  // Master permissions (almost all access except critical admin functions)
  static const List<String> _masterPermissions = [
    'patients',
    'appointments',
    'medical_records',
    'reports',
    'inventory',
    'staff_management',
    'billing',
    'rooms',
    'emergency',
    'pharmacy',
    'laboratory',
    'dashboard_stats',
  ];

  // Account permissions
  static const List<String> _accountPermissions = [
    'billing',
    'payments',
    'financial_reports',
    'invoices',
    'insurance',
    'dashboard_stats',
  ];

  // HR permissions
  static const List<String> _hrPermissions = [
    'staff_management',
    'employee_records',
    'payroll',
    'attendance',
    'leave_management',
    'recruitment',
    'dashboard_stats',
  ];

  // Store Management permissions
  static const List<String> _storeManagementPermissions = [
    'inventory',
    'pharmacy',
    'medical_supplies',
    'equipment',
    'vendors',
    'purchase_orders',
    'stock_reports',
    'dashboard_stats',
  ];

  // Pharmacy permissions
  static const List<String> _pharmacyPermissions = [
    'category_master',
    'company_master',
    'hsn_master',
    'supplier_master',
    'purchase_invoice',
    'purchase_return',
    'item_master',
    'salt_master',
    'opening_stock',
    'sale_invoice',
    'sale_return',
    'sale_report',
    'dashboard_stats',
  ];

  // Receptionist permissions
  static const List<String> _receptionistPermissions = [
    'appointments',
    'patients',
    'room_booking',
    'visitor_management',
    'basic_billing',
    'dashboard_stats',
    'ipd_registration',
  ];

  // User permissions (basic access)
  static const List<String> _userPermissions = [
    'view_appointments',
    'view_patients',
    'basic_reports',
    'dashboard_stats',
  ];

  // Get role-specific dashboard cards
  static List<DashboardCard> getDashboardCards(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return _adminDashboardCards;
      case UserRole.master:
        return _masterDashboardCards;
      case UserRole.account:
        return _accountDashboardCards;
      case UserRole.hr:
        return _hrDashboardCards;
      case UserRole.storeManagement:
        return _storeDashboardCards;
      case UserRole.pharmacy:
        return _pharmacyDashboardCards;
      case UserRole.receptionist:
        return _receptionistDashboardCards;
      case UserRole.user:
        return _userDashboardCards;
    }
  }

  // Admin dashboard cards
  static const List<DashboardCard> _adminDashboardCards = [
    DashboardCard(
      'System Overview',
      Icons.dashboard,
      AppColor.primaryColor,
      'system_overview',
    ),
    DashboardCard(
      'User Management',
      Icons.people,
      AppColor.successColor,
      'user_management',
    ),
    DashboardCard(
      'Role Management',
      Icons.security,
      AppColor.warningColor,
      'role_management',
    ),
    DashboardCard(
      'System Settings',
      Icons.settings,
      AppColor.errorColor,
      'system_settings',
    ),
    DashboardCard('Reports', Icons.analytics, AppColor.infoColor, 'reports'),
    DashboardCard(
      'Audit Logs',
      Icons.history,
      AppColor.mathColor,
      'audit_logs',
    ),
  ];

  // Master dashboard cards
  static const List<DashboardCard> _masterDashboardCards = [
    DashboardCard('Patients', Icons.people, AppColor.successColor, 'patients'),
    DashboardCard(
      'Appointments',
      Icons.calendar_today,
      AppColor.warningColor,
      'appointments',
    ),
    DashboardCard(
      'Medical Records',
      Icons.folder_shared,
      AppColor.mathColor,
      'medical_records',
    ),
    DashboardCard(
      'Staff Management',
      Icons.group,
      AppColor.primaryColor,
      'staff_management',
    ),
    DashboardCard(
      'Inventory',
      Icons.inventory,
      AppColor.infoColor,
      'inventory',
    ),
    DashboardCard('Reports', Icons.analytics, AppColor.errorColor, 'reports'),
  ];

  // Account dashboard cards
  static const List<DashboardCard> _accountDashboardCards = [
    DashboardCard('Billing', Icons.receipt, AppColor.successColor, 'billing'),
    DashboardCard('Payments', Icons.payment, AppColor.warningColor, 'payments'),
    DashboardCard(
      'Financial Reports',
      Icons.analytics,
      AppColor.primaryColor,
      'financial_reports',
    ),
    DashboardCard('Insurance', Icons.security, AppColor.infoColor, 'insurance'),
    DashboardCard(
      'Invoices',
      Icons.description,
      AppColor.mathColor,
      'invoices',
    ),
    DashboardCard('Revenue', Icons.trending_up, AppColor.errorColor, 'revenue'),
  ];

  // HR dashboard cards
  static const List<DashboardCard> _hrDashboardCards = [
    DashboardCard(
      'Employee Records',
      Icons.person,
      AppColor.primaryColor,
      'employee_records',
    ),
    DashboardCard(
      'Attendance',
      Icons.access_time,
      AppColor.successColor,
      'attendance',
    ),
    DashboardCard(
      'Leave Management',
      Icons.event_busy,
      AppColor.warningColor,
      'leave_management',
    ),
    DashboardCard(
      'Payroll',
      Icons.account_balance_wallet,
      AppColor.infoColor,
      'payroll',
    ),
    DashboardCard(
      'Recruitment',
      Icons.person_add,
      AppColor.mathColor,
      'recruitment',
    ),
    DashboardCard(
      'Performance',
      Icons.trending_up,
      AppColor.errorColor,
      'performance',
    ),
  ];

  // Store Management dashboard cards
  static const List<DashboardCard> _storeDashboardCards = [
    DashboardCard(
      'Inventory',
      Icons.inventory,
      AppColor.primaryColor,
      'inventory',
    ),
    DashboardCard(
      'Pharmacy',
      Icons.local_pharmacy,
      AppColor.successColor,
      'pharmacy',
    ),
    DashboardCard(
      'Medical Supplies',
      Icons.medical_services,
      AppColor.warningColor,
      'medical_supplies',
    ),
    DashboardCard('Equipment', Icons.biotech, AppColor.infoColor, 'equipment'),
    DashboardCard(
      'Purchase Orders',
      Icons.shopping_cart,
      AppColor.mathColor,
      'purchase_orders',
    ),
    DashboardCard(
      'Stock Reports',
      Icons.analytics,
      AppColor.errorColor,
      'stock_reports',
    ),
  ];

  // Pharmacy dashboard cards
  static const List<DashboardCard> _pharmacyDashboardCards = [
    DashboardCard('Category Master', Icons.category, AppColor.primaryColor, 'category_master'),
    DashboardCard('Item Master', Icons.inventory, AppColor.infoColor, 'item_master'),
    DashboardCard('Salt Master', Icons.science, AppColor.mathColor, 'salt_master'),
    DashboardCard('Purchase', Icons.shopping_cart, AppColor.successColor, 'purchase_invoice'),
    DashboardCard('Purchase Return', Icons.assignment_return, AppColor.overdueColor, 'purchase_return'),
    DashboardCard('Sale', Icons.point_of_sale, AppColor.warningColor, 'sale_invoice'),
    DashboardCard('Stock', Icons.inventory, AppColor.infoColor, 'opening_stock'),
    DashboardCard('Returns', Icons.assignment_return, AppColor.mathColor, 'sale_return'),
    DashboardCard('Reports', Icons.analytics, AppColor.errorColor, 'sale_report'),
  ];

  // Receptionist dashboard cards
  static const List<DashboardCard> _receptionistDashboardCards = [
    DashboardCard(
      'Appointments',
      Icons.calendar_today,
      AppColor.primaryColor,
      'appointments',
    ),
    DashboardCard(
      'Opd Registration',
      Icons.person_add,
      AppColor.successColor,
      'patient_registration',
    ),
    DashboardCard(
      'Room Booking',
      Icons.bed,
      AppColor.warningColor,
      'room_booking',
    ),
    DashboardCard(
      'Visitor Management',
      Icons.how_to_reg,
      AppColor.infoColor,
      'visitor_management',
    ),
    DashboardCard(
      'Queue Management',
      Icons.queue,
      AppColor.mathColor,
      'queue_management',
    ),
    DashboardCard(
      'Ipd Registration',
      Icons.person_add,
      AppColor.overdueColor,
      'ipd_registration',
    ),
  ];

  // User dashboard cards
  static const List<DashboardCard> _userDashboardCards = [
    DashboardCard(
      'My Appointments',
      Icons.calendar_today,
      AppColor.primaryColor,
      'my_appointments',
    ),
    DashboardCard(
      'My Records',
      Icons.folder,
      AppColor.successColor,
      'my_records',
    ),
    DashboardCard(
      'My Profile',
      Icons.person,
      AppColor.warningColor,
      'my_profile',
    ),
    DashboardCard(
      'Basic Reports',
      Icons.description,
      AppColor.infoColor,
      'basic_reports',
    ),
  ];
}

class DashboardCard {
  final String title;
  final IconData icon;
  final Color color;
  final String feature;

  const DashboardCard(this.title, this.icon, this.color, this.feature);
}
