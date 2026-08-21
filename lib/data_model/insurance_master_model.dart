class InsuranceMasterData {
  final int? insuranceId;
  final String? insuranceCompnyName;

  InsuranceMasterData({
    this.insuranceId,
    this.insuranceCompnyName,
  });

  factory InsuranceMasterData.fromJson(Map<String, dynamic> json) {
    return InsuranceMasterData(
      insuranceId: json['insuranceId'],
      insuranceCompnyName: json['insuranceCompnyName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'insuranceId': insuranceId,
      'insuranceCompnyName': insuranceCompnyName,
    };
  }
}

class InsuranceMasterResponse {
  final List<InsuranceMasterData>? data;
  final String? message;
  final int? status;

  InsuranceMasterResponse({
    this.data,
    this.message,
    this.status,
  });

  factory InsuranceMasterResponse.fromJson(Map<String, dynamic> json) {
    return InsuranceMasterResponse(
      data: json['data'] != null
          ? (json['data'] as List)
              .map((item) => InsuranceMasterData.fromJson(item))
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
