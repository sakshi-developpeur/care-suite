class DoctorData {
  final int? drId;
  final int? deptId;
  final String? doctorRegNo;
  final String? drName;
  final String? gender;
  final int? age;
  final String? address;
  final String? contactNo;
  final String? licenceNo;
  final String? doctorSpecialization;
  final List<String>? qualification;
  final double? consultancyCharge;
  final double? doctorCharge;
  final String? joiningDt;
  final String? relievingDt;
  final String? depName;

  DoctorData({
    this.drId,
    this.deptId,
    this.doctorRegNo,
    this.drName,
    this.gender,
    this.age,
    this.address,
    this.contactNo,
    this.licenceNo,
    this.doctorSpecialization,
    this.qualification,
    this.consultancyCharge,
    this.doctorCharge,
    this.joiningDt,
    this.relievingDt,
    this.depName,
  });

  factory DoctorData.fromJson(Map<String, dynamic> json) {
    return DoctorData(
      drId: json['drId'],
      deptId: json['deptId'],
      doctorRegNo: json['doctorRegNo'],
      drName: json['drName'],
      gender: json['gender'],
      age: json['age'],
      address: json['address'],
      contactNo: json['contactNo'],
      licenceNo: json['licenceNo'],
      doctorSpecialization: json['doctorSpecialization'],
      qualification: json['qualification'] != null 
          ? List<String>.from(json['qualification']) 
          : null,
      consultancyCharge: json['consultancyCharge']?.toDouble(),
      doctorCharge: json['doctorCharge']?.toDouble(),
      joiningDt: json['joiningDt'],
      relievingDt: json['relievingDt'],
      depName: json['depName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'drId': drId,
      'deptId': deptId,
      'doctorRegNo': doctorRegNo,
      'drName': drName,
      'gender': gender,
      'age': age,
      'address': address,
      'contactNo': contactNo,
      'licenceNo': licenceNo,
      'doctorSpecialization': doctorSpecialization,
      'qualification': qualification,
      'consultancyCharge': consultancyCharge,
      'doctorCharge': doctorCharge,
      'joiningDt': joiningDt,
      'relievingDt': relievingDt,
      'depName': depName,
    };
  }
}

class DoctorResponse {
  final List<DoctorData> data;
  final String message;
  final int status;

  DoctorResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory DoctorResponse.fromJson(Map<String, dynamic> json) {
    return DoctorResponse(
      data: (json['data'] as List)
          .map((item) => DoctorData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

class DepartmentData {
  final int? deptId;
  final String? grade;
  final String? depName;
  final String? description;
  final bool? isActive;

  DepartmentData({
    this.deptId,
    this.grade,
    this.depName,
    this.description,
    this.isActive,
  });

  factory DepartmentData.fromJson(Map<String, dynamic> json) {
    return DepartmentData(
      deptId: json['deptId'],
      grade: json['grade'],
      depName: json['depName'],
      description: json['description'],
      isActive: json['isActive'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'deptId': deptId,
      'grade': grade,
      'depName': depName,
      'description': description,
      'isActive': isActive,
    };
  }
}

class DepartmentResponse {
  final List<DepartmentData> data;
  final String message;
  final int status;

  DepartmentResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory DepartmentResponse.fromJson(Map<String, dynamic> json) {
    return DepartmentResponse(
      data: (json['data'] as List)
          .map((item) => DepartmentData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

