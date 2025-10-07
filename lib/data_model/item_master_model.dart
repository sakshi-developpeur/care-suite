
class ItemMasterResponse {
  final List<ItemMasterData> data;
  final String message;
  final int status;

  ItemMasterResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory ItemMasterResponse.fromJson(Map<String, dynamic> json) {
    return ItemMasterResponse(
      data: List<ItemMasterData>.from(json['data'].map((x) => ItemMasterData.fromJson(x))),
      message: json['message'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': List<dynamic>.from(data.map((x) => x.toJson())),
      'message': message,
      'status': status,
    };
  }
}

class ItemMasterData {
  final int? medicineId;
  final String? categoryName;
  final String? companyName;
  final String? medicineName;
  final int? companyId;
  final int? medicineCategoryId;
  final String? purcaseDate;
  final bool? itmeStatus;
  final String? rackNoString;
  final int? hsnIdLong;
  final String? hsnCodeString;
  final int? taxId;
  final String? conversion;
  final double? mrp;
  final double? purchaseRate;
  final int? costPerPcs;
  final int? reOrderQty;
  final int? maxQty;
  final String? discountApplicable;
  final double? itemDisc1;
  final double? itemDisc2;
  final double? maxDisc;
  final double? minMargin;

  ItemMasterData({
    this.medicineId,
    this.categoryName,
    this.companyName,
    this.medicineName,
    this.companyId,
    this.medicineCategoryId,
    this.purcaseDate,
    this.itmeStatus,
    this.rackNoString,
    this.hsnIdLong,
    this.hsnCodeString,
    this.taxId,
    this.conversion,
    this.mrp,
    this.purchaseRate,
    this.costPerPcs,
    this.reOrderQty,
    this.maxQty,
    this.discountApplicable,
    this.itemDisc1,
    this.itemDisc2,
    this.maxDisc,
    this.minMargin,
  });

  factory ItemMasterData.fromJson(Map<String, dynamic> json) {
    return ItemMasterData(
      medicineId: json['medicineId'],
      categoryName: json['categoryName'],
      companyName: json['companyName'],
      medicineName: json['medicineName'],
      companyId: json['companyId'],
      medicineCategoryId: json['medicineCategoryId'],
      purcaseDate: json['purcaseDate'],
      itmeStatus: json['itmeStatus'],
      rackNoString: json['rackNoString'],
      hsnIdLong: json['hsnIdLong'],
      hsnCodeString: json['hsnCodeString'],
      taxId: json['taxId'],
      conversion: json['conversion'],
      mrp: json['mrp']?.toDouble(),
      purchaseRate: json['purchaseRate']?.toDouble(),
      costPerPcs: json['costPerPcs'],
      reOrderQty: json['reOrderQty'],
      maxQty: json['maxQty'],
      discountApplicable: json['discountApplicable'],
      itemDisc1: json['itemDisc1']?.toDouble(),
      itemDisc2: json['itemDisc2']?.toDouble(),
      maxDisc: json['maxDisc']?.toDouble(),
      minMargin: json['minMargin']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'medicineId': medicineId,
      'categoryName': categoryName,
      'companyName': companyName,
      'medicineName': medicineName,
      'companyId': companyId,
      'medicineCategoryId': medicineCategoryId,
      'purcaseDate': purcaseDate,
      'itmeStatus': itmeStatus,
      'rackNoString': rackNoString,
      'hsnIdLong': hsnIdLong,
      'hsnCodeString': hsnCodeString,
      'taxId': taxId,
      'conversion': conversion,
      'mrp': mrp,
      'purchaseRate': purchaseRate,
      'costPerPcs': costPerPcs,
      'reOrderQty': reOrderQty,
      'maxQty': maxQty,
      'discountApplicable': discountApplicable,
      'itemDisc1': itemDisc1,
      'itemDisc2': itemDisc2,
      'maxDisc': maxDisc,
      'minMargin': minMargin,
    };
  }
}
