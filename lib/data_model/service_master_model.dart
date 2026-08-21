class ServiceMasterData {
  final int? serId;
  final String? serviceTypeName;
  final String? serviceName;
  final double? serviceRate;
  final String? remark;
  final int? id;

  ServiceMasterData({
    this.serId,
    this.serviceTypeName,
    this.serviceName,
    this.serviceRate,
    this.remark,
    this.id,
  });

  factory ServiceMasterData.fromJson(Map<String, dynamic> json) {
    return ServiceMasterData(
      serId: json['serId'],
      serviceTypeName: json['serviceTypeName'],
      serviceName: json['serviceName'],
      serviceRate: json['serviceRate']?.toDouble(),
      remark: json['remark'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'serId': serId,
      'serviceTypeName': serviceTypeName,
      'serviceName': serviceName,
      'serviceRate': serviceRate,
      'remark': remark,
      'id': id,
    };
  }
}

class ServiceMasterResponse {
  final List<ServiceMasterData> data;
  final String message;
  final int status;

  ServiceMasterResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory ServiceMasterResponse.fromJson(Map<String, dynamic> json) {
    return ServiceMasterResponse(
      data: (json['data'] as List)
          .map((item) => ServiceMasterData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

