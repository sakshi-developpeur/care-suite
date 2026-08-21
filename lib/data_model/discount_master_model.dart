class DiscountMasterData {
  final int? discountId;
  final double? discountPercentage;
  final int? userId;
  final String? roles;

  DiscountMasterData({
    this.discountId,
    this.discountPercentage,
    this.userId,
    this.roles,
  });

  factory DiscountMasterData.fromJson(Map<String, dynamic> json) {
    return DiscountMasterData(
      discountId: json['discountId'],
      discountPercentage: json['discountPercentage']?.toDouble(),
      userId: json['userId'],
      roles: json['roles'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'discountId': discountId,
      'discountPercentage': discountPercentage,
      'userId': userId,
      'roles': roles,
    };
  }
}

class DiscountMasterResponse {
  final List<DiscountMasterData>? data;
  final String? message;
  final int? status;

  DiscountMasterResponse({
    this.data,
    this.message,
    this.status,
  });

  factory DiscountMasterResponse.fromJson(Map<String, dynamic> json) {
    return DiscountMasterResponse(
      data: json['data'] != null
          ? (json['data'] as List)
              .map((item) => DiscountMasterData.fromJson(item))
              .toList()
          : null,
      message: json['message'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.map((item) => item.toJson()).toList(),
      'message': message,
      'status': status,
    };
  }
}

// User model for dropdown
class UserData {
  final int? userId;
  final String? userName;
  final String? name;
  final String? email;
  final List<String>? roles;

  UserData({
    this.userId,
    this.userName,
    this.name,
    this.email,
    this.roles,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      userId: json['userId'],
      userName: json['userName'],
      name: json['name'],
      email: json['email'],
      roles: json['roles'] != null ? List<String>.from(json['roles']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'name': name,
      'email': email,
      'roles': roles,
    };
  }
}

class UserResponse {
  final List<UserData>? data;
  final String? message;
  final int? status;

  UserResponse({
    this.data,
    this.message,
    this.status,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      data: json['data'] != null
          ? (json['data'] as List)
              .map((item) => UserData.fromJson(item))
              .toList()
          : null,
      message: json['message'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.map((item) => item.toJson()).toList(),
      'message': message,
      'status': status,
    };
  }
}
