class OpeningStockResponse {
  final List<OpeningStockData>? data;
  final String? message;
  final int? status;

  OpeningStockResponse({
    this.data,
    this.message,
    this.status,
  });

  factory OpeningStockResponse.fromJson(Map<String, dynamic> json) {
    return OpeningStockResponse(
      data: json['data'] != null
          ? (json['data'] is List
              ? (json['data'] as List)
                  .map((item) => OpeningStockData.fromJson(item))
                  .toList()
              : [OpeningStockData.fromJson(json['data'])])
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

class OpeningStockData {
  final int? stockId;
  final String? date;
  final int? medicineId;
  final int? companyId;
  final String? companyName;
  final String? medicineName;
  final String? batchNo;
  final String? expiryDate;
  final double? quantityPacket;
  final int? quantityPcs;
  final double? mrp;
  final double? purchaseRate;

  OpeningStockData({
    this.stockId,
    this.date,
    this.medicineId,
    this.companyId,
    this.companyName,
    this.medicineName,
    this.batchNo,
    this.expiryDate,
    this.quantityPacket,
    this.quantityPcs,
    this.mrp,
    this.purchaseRate,
  });

  factory OpeningStockData.fromJson(Map<String, dynamic> json) {
    return OpeningStockData(
      stockId: json['stockId'],
      date: json['date'],
      medicineId: json['medicineId'],
      companyId: json['companyId'],
      companyName: json['companyName'],
      medicineName: json['medicineName'],
      batchNo: json['batchNo'],
      expiryDate: json['expiryDate'],
      quantityPacket: json['quantityPacket']?.toDouble(),
      quantityPcs: json['quantityPcs'],
      mrp: json['mrp']?.toDouble(),
      purchaseRate: json['purchaseRate']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stockId': stockId,
      'date': date,
      'medicineId': medicineId,
      'companyId': companyId,
      'companyName': companyName,
      'medicineName': medicineName,
      'batchNo': batchNo,
      'expiryDate': expiryDate,
      'quantityPacket': quantityPacket,
      'quantityPcs': quantityPcs,
      'mrp': mrp,
      'purchaseRate': purchaseRate,
    };
  }
}
