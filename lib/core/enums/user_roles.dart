enum UserRole {
  admin,
  account,
  hr,
  user,
  storeManagement,
  receptionist,
  master,
  pharmacy,
  diagnostics,
}

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.account:
        return 'Account';
      case UserRole.hr:
        return 'HR';
      case UserRole.user:
        return 'User';
      case UserRole.storeManagement:
        return 'Store Management';
      case UserRole.receptionist:
        return 'Receptionist';
      case UserRole.master:
        return 'Master';
      case UserRole.pharmacy:
        return 'Pharmacy';
      case UserRole.diagnostics:
        return 'Diagnostics';
    }
  }

  String get value {
    switch (this) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.account:
        return 'Account';
      case UserRole.hr:
        return 'HR';
      case UserRole.user:
        return 'User';
      case UserRole.storeManagement:
        return 'Store Management';
      case UserRole.receptionist:
        return 'Receptionist';
      case UserRole.master:
        return 'Master';
      case UserRole.pharmacy:
        return 'Pharmacy';
      case UserRole.diagnostics:
        return 'Diagnostics';
    }
  }

  static UserRole fromString(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return UserRole.admin;
      case 'account':
        return UserRole.account;
      case 'hr':
        return UserRole.hr;
      case 'user':
        return UserRole.user;
      case 'store management':
      case 'storemanagement':
        return UserRole.storeManagement;
      case 'receptionist':
        return UserRole.receptionist;
      case 'master':
        return UserRole.master;
      case 'pharmacy':
        return UserRole.pharmacy;
      case 'diagnostics':
        return UserRole.diagnostics;
      default:
        return UserRole.user;
    }
  }
}
