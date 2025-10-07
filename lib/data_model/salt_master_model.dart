class SaltMasterResponse {
  final List<SaltMasterData>? data;
  final String? message;
  final int? status;

  SaltMasterResponse({
    this.data,
    this.message,
    this.status,
  });

  factory SaltMasterResponse.fromJson(Map<String, dynamic> json) {
    return SaltMasterResponse(
      data: json['data'] != null
          ? (json['data'] is List
              ? (json['data'] as List)
                  .map((item) => SaltMasterData.fromJson(item))
                  .toList()
              : [SaltMasterData.fromJson(json['data'])])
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

class SaltMasterData {
  final int? saltmasterIdLong;
  final String? saltNameString;

  SaltMasterData({
    this.saltmasterIdLong,
    this.saltNameString,
  });

  factory SaltMasterData.fromJson(Map<String, dynamic> json) {
    return SaltMasterData(
      saltmasterIdLong: json['saltmasterIdLong'],
      saltNameString: json['saltNameString'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'saltmasterIdLong': saltmasterIdLong,
      'saltNameString': saltNameString,
    };
  }
}
