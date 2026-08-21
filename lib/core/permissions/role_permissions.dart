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

      case UserRole.diagnostics:
        return _diagnosticsPermissions.contains(feature);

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

  // Master permissions (Master Data specific items)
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
    // Master Data specific permissions
    'medicine_time',
    'department_master',
    'doctor_master',
    'service_type_master',
    'service_master',
    'room_type_master',
    'room_master',
    'shift_master',
    'diagnosis_master',
    'discount_master',
    'tax_master',
    'insurance_master',
    'ambulance_master',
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

  // Diagnostics permissions
  static const List<String> _diagnosticsPermissions = [
    'test_type_master',
    'test_category_master',
    'test_master',
    'blood_purchase',
    'lab_material_purchase',
    'xray_master',
    'ultrasound_master',
    'sub_test_master',
    'test_booking',
    'blood_sugar_strip_purchase',
    'material_purchase',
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
      case UserRole.diagnostics:
        return _diagnosticsDashboardCards;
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

  // Master dashboard cards (4 specific Master Data quick actions)
  static const List<DashboardCard> _masterDashboardCards = [
    DashboardCard('Medicine Time', Icons.access_time, AppColor.primaryColor, 'medicine_time'),
    DashboardCard('Department Master', Icons.business, AppColor.successColor, 'department_master'),
    DashboardCard('Diagnosis Master', Icons.medical_services, AppColor.warningColor, 'diagnosis_master'),
    DashboardCard('Discount Master', Icons.money_off, AppColor.errorColor, 'discount_master'),
    DashboardCard('Doctor Master', Icons.person, AppColor.infoColor, 'doctor_master'),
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

  // Diagnostics dashboard cards
  static const List<DashboardCard> _diagnosticsDashboardCards = [
    DashboardCard('Test Type Master', Icons.science, AppColor.primaryColor, 'test_type_master'),
    DashboardCard('Test Category Master', Icons.category, AppColor.successColor, 'test_category_master'),
    DashboardCard('Test Master', Icons.medical_services, AppColor.warningColor, 'test_master'),
    DashboardCard('Blood Purchase', Icons.local_hospital, AppColor.errorColor, 'blood_purchase'),
    DashboardCard('Lab Material Purchase', Icons.shopping_cart, AppColor.infoColor, 'lab_material_purchase'),
    DashboardCard('X-Ray Master', Icons.radio_button_checked, AppColor.mathColor, 'xray_master'),
    DashboardCard('Ultrasound Master', Icons.waves, AppColor.overdueColor, 'ultrasound_master'),
    DashboardCard('Test Booking', Icons.calendar_today, AppColor.primaryColor, 'test_booking'),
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
