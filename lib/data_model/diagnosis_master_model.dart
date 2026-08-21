class DiagnosisMasterData {
  final int? diagnosisId;
  final String? diagnosis;
  final String? managementOperation;
  final String? advice;

  DiagnosisMasterData({
    this.diagnosisId,
    this.diagnosis,
    this.managementOperation,
    this.advice,
  });

  factory DiagnosisMasterData.fromJson(Map<String, dynamic> json) {
    return DiagnosisMasterData(
      diagnosisId: json['diagnosisId'],
      diagnosis: json['diagnosis'],
      managementOperation: json['managementOperation'],
      advice: json['advice'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'diagnosisId': diagnosisId,
      'diagnosis': diagnosis,
      'managementOperation': managementOperation,
      'advice': advice,
    };
  }
}

class DiagnosisMasterResponse {
  final List<DiagnosisMasterData>? data;
  final String? message;
  final int? status;

  DiagnosisMasterResponse({
    this.data,
    this.message,
    this.status,
  });

  factory DiagnosisMasterResponse.fromJson(Map<String, dynamic> json) {
    return DiagnosisMasterResponse(
      data: json['data'] != null
          ? (json['data'] as List)
              .map((item) => DiagnosisMasterData.fromJson(item))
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
