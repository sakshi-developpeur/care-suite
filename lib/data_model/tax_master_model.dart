class TaxMasterData {
  final int? taxId;
  final int? tax;
  final String? status;

  TaxMasterData({
    this.taxId,
    this.tax,
    this.status,
  });

  factory TaxMasterData.fromJson(Map<String, dynamic> json) {
    return TaxMasterData(
      taxId: json['taxId'],
      tax: json['tax'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taxId': taxId,
      'tax': tax,
      'status': status,
    };
  }
}

class TaxMasterResponse {
  final List<TaxMasterData>? data;
  final String? message;
  final int? status;

  TaxMasterResponse({
    this.data,
    this.message,
    this.status,
  });

  factory TaxMasterResponse.fromJson(Map<String, dynamic> json) {
    return TaxMasterResponse(
      data: json['data'] != null
          ? (json['data'] as List)
              .map((item) => TaxMasterData.fromJson(item))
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
