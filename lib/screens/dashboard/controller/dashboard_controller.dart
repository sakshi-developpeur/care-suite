import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import '../../../app_manager/user_data.dart';
import '../../../core/enums/user_roles.dart';
import '../../../core/permissions/role_permissions.dart';
// import '../../../core/services/role_navigation_service.dart';

class DashboardController extends BaseController {
  // User data observable
  final RxString userName = ''.obs;
  final RxString userEmail = ''.obs;
  final RxInt userId = 0.obs;
  final Rx<UserRole> userRole = UserRole.user.obs;
  final RxList<DashboardCard> dashboardCards = <DashboardCard>[].obs;
  final RxString roleDisplayName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  // Load user data from storage
  void _loadUserData() {
    try {
      final loginData = UserData().getLoginData;
      userName.value = loginData.name ?? 'User';
      userEmail.value = loginData.email ?? '';
      userId.value = loginData.id ?? 0;

      // Get user role
      final roleString = loginData.role ?? 'User';
      userRole.value = UserRoleExtension.fromString(roleString);
      roleDisplayName.value = userRole.value.displayName;

      // Load role-specific dashboard cards
      dashboardCards.value = RolePermissions.getDashboardCards(userRole.value);
    } catch (e) {
      // Handle error or redirect to login
      userName.value = 'Guest';
      userEmail.value = '';
      userId.value = 0;
      userRole.value = UserRole.user;
      roleDisplayName.value = 'User';
      dashboardCards.value = RolePermissions.getDashboardCards(UserRole.user);
    }
  }

  // Logout function
  void logout() async {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              // Clear user data
              UserData().removeUserData();
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  // Navigate to profile
  void goToProfile() {
    Get.snackbar(
      'Info',
      'Profile screen will be implemented soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Navigate to feature with role check
  void navigateToFeature(String route, String feature) {
    if (RolePermissions.hasAccess(userRole.value, feature)) {
      // Handle specific navigation for pharmacy features
      switch (feature) {
        case 'category_master':
          Get.toNamed('/pharmacy/category-master');
          break;
        case 'company_master':
          Get.toNamed('/pharmacy/company-master');
          break;
        case 'hsn_master':
          Get.toNamed('/pharmacy/hsn-master');
          break;
        case 'supplier_master':
          Get.toNamed('/pharmacy/supplier-master');
          break;
        case 'item_master':
          Get.toNamed('/pharmacy/item-master');
          break;
        case 'salt_master':
          Get.toNamed('/pharmacy/salt-master');
          break;
        case 'opening_stock':
          Get.toNamed('/pharmacy/opening-stock');
          break;
        case 'purchase_invoice':
          Get.toNamed('/pharmacy/purchase-invoice');
          break;
        case 'purchase_return':
          Get.toNamed('/pharmacy/purchase-return');
          break;
        case 'sale_invoice':
          Get.toNamed('/pharmacy/sale-invoice');
          break;
        case 'sale_return':
          Get.toNamed('/pharmacy/sale-return');
          break;
        case 'sale_report':
          Get.snackbar(
            'Info',
            'Sale Report will be implemented soon',
            snackPosition: SnackPosition.BOTTOM,
          );
          break;
        case 'medicine_time':
          Get.toNamed('/master/medicine-time');
          break;
        case 'department_master':
          Get.toNamed('/master/department-master');
          break;
        case 'diagnosis_master':
          Get.toNamed('/master/diagnosis-master');
          break;
        case 'discount_master':
          Get.toNamed('/master/discount-master');
          break;
        case 'doctor_master':
          Get.toNamed('/master/doctor-master');
          break;
        // Diagnostics features
        case 'test_type_master':
          Get.toNamed('/diagnostics/test-type-master');
          break;
        case 'test_category_master':
          Get.snackbar(
            'Info',
            'Test Category Master will be implemented soon',
            snackPosition: SnackPosition.BOTTOM,
          );
          break;
        case 'test_master':
          Get.snackbar(
            'Info',
            'Test Master will be implemented soon',
            snackPosition: SnackPosition.BOTTOM,
          );
          break;
        case 'blood_purchase':
          Get.snackbar(
            'Info',
            'Blood Purchase will be implemented soon',
            snackPosition: SnackPosition.BOTTOM,
          );
          break;
        case 'lab_material_purchase':
          Get.snackbar(
            'Info',
            'Lab Material Purchase will be implemented soon',
            snackPosition: SnackPosition.BOTTOM,
          );
          break;
        case 'xray_master':
          Get.snackbar(
            'Info',
            'X-Ray Master will be implemented soon',
            snackPosition: SnackPosition.BOTTOM,
          );
          break;
        case 'ultrasound_master':
          Get.snackbar(
            'Info',
            'Ultrasound Master will be implemented soon',
            snackPosition: SnackPosition.BOTTOM,
          );
          break;
        case 'test_booking':
          Get.snackbar(
            'Info',
            'Test Booking will be implemented soon',
            snackPosition: SnackPosition.BOTTOM,
          );
          break;
        default:
          // Navigation is handled within hasAccess for other special cases
          break;
      }
    } else {
      Get.snackbar(
        'Access Denied',
        'You do not have permission to access this feature',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.errorColor,
        colorText: AppColor.surfaceColor,
      );
    }
  }

  // // Check if user has access to a feature
  // bool hasAccess(String feature) {
  //   return RolePermissions.hasAccess(userRole.value, feature);
  // }

  // Get role-specific statistics
  Map<String, dynamic> getRoleBasedStats() {
    switch (userRole.value) {
      case UserRole.admin:
        return {
          'Total Users': '245',
          'Active Sessions': '78',
          'System Health': '98%',
          'Audit Logs': '1,234',
        };
      case UserRole.master:
        return {
          'Medicine Times': '8',
          'Departments': '12',
          'Diagnosis Codes': '156',
          'Doctors': '45',
        };
      case UserRole.account:
        return {
          'Monthly Revenue': '₹2,45,000',
          'Pending Bills': '45',
          'Insurance Claims': '23',
          'Collections': '₹1,89,000',
        };
      case UserRole.hr:
        return {
          'Total Employees': '87',
          'Present Today': '82',
          'On Leave': '5',
          'New Joinings': '3',
        };
      case UserRole.storeManagement:
        return {
          'Total Items': '1,456',
          'Low Stock': '23',
          'Expired Items': '8',
          'Purchase Orders': '12',
        };
      case UserRole.pharmacy:
        return {
          'Categories': '12',
          'Items': '2,340',
          'Opening Stock': '1,120',
          'Today Sales': '₹45,200',
        };
      case UserRole.receptionist:
        return {
          'Today Appointments': '45',
          'Walk-ins': '12',
          'Available Rooms': '8',
          'Waiting Patients': '6',
        };
      case UserRole.user:
        return {
          'My Appointments': '3',
          'Upcoming': '2',
          'Completed': '15',
          'Pending Reports': '1',
        };
      case UserRole.diagnostics:
        return {
          'Test Types': '25',
          'Test Categories': '8',
          'Tests Today': '45',
          'Pending Reports': '12',
        };
    }
  }
}
