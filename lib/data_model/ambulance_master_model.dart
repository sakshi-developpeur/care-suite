class AmbulanceMasterData {
  final int? ambulanceId;
  final String? ambulanceNumber;
  final bool? ambulanceStatus;
  final String? createDate;
  final int? empCode;
  final String? empName;
  final String? empMobile;

  AmbulanceMasterData({
    this.ambulanceId,
    this.ambulanceNumber,
    this.ambulanceStatus,
    this.createDate,
    this.empCode,
    this.empName,
    this.empMobile,
  });

  factory AmbulanceMasterData.fromJson(Map<String, dynamic> json) {
    return AmbulanceMasterData(
      ambulanceId: json['ambulanceId'],
      ambulanceNumber: json['ambulanceNumber'],
      ambulanceStatus: json['ambulanceStatus'],
      createDate: json['createDate'],
      empCode: json['empCode'],
      empName: json['empName'],
      empMobile: json['empMobile'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ambulanceId': ambulanceId,
      'ambulanceNumber': ambulanceNumber,
      'ambulanceStatus': ambulanceStatus,
      'createDate': createDate,
      'empCode': empCode,
      'empName': empName,
      'empMobile': empMobile,
    };
  }
}

class AmbulanceMasterResponse {
  final List<AmbulanceMasterData>? data;
  final String? message;
  final int? status;

  AmbulanceMasterResponse({
    this.data,
    this.message,
    this.status,
  });

  factory AmbulanceMasterResponse.fromJson(Map<String, dynamic> json) {
    return AmbulanceMasterResponse(
      data: json['data'] != null
          ? (json['data'] as List)
              .map((item) => AmbulanceMasterData.fromJson(item))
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

class DriverData {
  final int? empCode;
  final String? empName;
  final String? empMobile;
  final String? designationName;

  DriverData({
    this.empCode,
    this.empName,
    this.empMobile,
    this.designationName,
  });

  factory DriverData.fromJson(Map<String, dynamic> json) {
    return DriverData(
      empCode: json['empCode'],
      empName: json['empName'],
      empMobile: json['empMobile'],
      designationName: json['designationName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'empCode': empCode,
      'empName': empName,
      'empMobile': empMobile,
      'designationName': designationName,
    };
  }
}

class DriverResponse {
  final List<DriverData>? data;
  final String? message;
  final int? status;

  DriverResponse({
    this.data,
    this.message,
    this.status,
  });

  factory DriverResponse.fromJson(Map<String, dynamic> json) {
    return DriverResponse(
      data: json['data'] != null
          ? (json['data'] as List)
              .map((item) => DriverData.fromJson(item))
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
