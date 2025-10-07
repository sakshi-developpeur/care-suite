class TaxResponse {
  final List<TaxData> data;
  final String message;
  final int status;

  TaxResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory TaxResponse.fromJson(Map<String, dynamic> json) {
    return TaxResponse(
      data: (json['data'] as List)
          .map((item) => TaxData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

class TaxData {
  final int? taxId;
  final int? tax;
  final String? status;

  TaxData({
    this.taxId,
    this.tax,
    this.status,
  });

  factory TaxData.fromJson(Map<String, dynamic> json) {
    return TaxData(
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
