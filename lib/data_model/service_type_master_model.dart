class ServiceTypeMasterData {
  final int? id;
  final String? serviceTypeName;
  final String? description;

  ServiceTypeMasterData({
    this.id,
    this.serviceTypeName,
    this.description,
  });

  factory ServiceTypeMasterData.fromJson(Map<String, dynamic> json) {
    return ServiceTypeMasterData(
      id: json['id'],
      serviceTypeName: json['serviceTypeName'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceTypeName': serviceTypeName,
      'description': description,
    };
  }
}

class ServiceTypeMasterResponse {
  final List<ServiceTypeMasterData> data;
  final String message;
  final int status;

  ServiceTypeMasterResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory ServiceTypeMasterResponse.fromJson(Map<String, dynamic> json) {
    return ServiceTypeMasterResponse(
      data: (json['data'] as List)
          .map((item) => ServiceTypeMasterData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

