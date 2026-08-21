class TestTypeMasterData {
  final int? typeId;
  final String? typeName;
  final String? description;
  final bool? active;
  final String? entryDate;

  TestTypeMasterData({
    this.typeId,
    this.typeName,
    this.description,
    this.active,
    this.entryDate,
  });

  factory TestTypeMasterData.fromJson(Map<String, dynamic> json) {
    return TestTypeMasterData(
      typeId: json['typeId'],
      typeName: json['typeName'],
      description: json['description'],
      active: json['active'],
      entryDate: json['entryDate'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'typeId': typeId,
      'typeName': typeName,
      'description': description,
      'active': active,
      'entryDate': entryDate,
    };
  }
}

class TestTypeMasterResponse {
  final List<TestTypeMasterData>? data;
  final String? message;
  final int? status;

  TestTypeMasterResponse({
    this.data,
    this.message,
    this.status,
  });

  factory TestTypeMasterResponse.fromJson(Map<String, dynamic> json) {
    return TestTypeMasterResponse(
      data: json['data'] != null
          ? (json['data'] as List)
              .map((item) => TestTypeMasterData.fromJson(item))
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
