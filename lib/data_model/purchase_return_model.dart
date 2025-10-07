class PurchaseReturnResponse {
  final List<PurchaseReturnData> data;
  final String message;
  final int status;

  PurchaseReturnResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory PurchaseReturnResponse.fromJson(Map<String, dynamic> json) {
    return PurchaseReturnResponse(
      data: (json['data'] as List)
          .map((item) => PurchaseReturnData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

class PurchaseReturnData {
  final int? purchaseReturnId;
  final String? purchaseDate;
  final String? purNo;
  final String? billNo;
  final String? billDate;
  final List<String>? medcineName;
  final List<String>? batchNo;
  final List<String>? expiryDates;
  final List<int>? quntity;
  final String? packetOrPcs;
  final int? freeQuntity;
  final List<double>? rate;
  final List<double>? mrp;
  final double? costPerPcs;
  final List<double>? amount;
  final List<double>? itemDiscAmnt;
  final List<int>? taxId;
  final List<double>? netAmount;
  final List<String>? unit;
  final int? supplierId;
  final String? supplierName;
  final String? supplieEmail;
  final String? phoneNo;
  final double? discAmnt;
  final double? totalAmount;
  final String? payMode;
  final double? cgst;
  final double? igst;
  final double? sgst;
  final double? paid;
  final double? netAmnt;
  final double? balance;
  final double? freight;
  final String? serviceName;
  final double? otherCharges;
  final String? hospitalService;
  final String? ewayBill;

  PurchaseReturnData({
    this.purchaseReturnId,
    this.purchaseDate,
    this.purNo,
    this.billNo,
    this.billDate,
    this.medcineName,
    this.batchNo,
    this.expiryDates,
    this.quntity,
    this.packetOrPcs,
    this.freeQuntity,
    this.rate,
    this.mrp,
    this.costPerPcs,
    this.amount,
    this.itemDiscAmnt,
    this.taxId,
    this.netAmount,
    this.unit,
    this.supplierId,
    this.supplierName,
    this.supplieEmail,
    this.phoneNo,
    this.discAmnt,
    this.totalAmount,
    this.payMode,
    this.cgst,
    this.igst,
    this.sgst,
    this.paid,
    this.netAmnt,
    this.balance,
    this.freight,
    this.serviceName,
    this.otherCharges,
    this.hospitalService,
    this.ewayBill,
  });

  factory PurchaseReturnData.fromJson(Map<String, dynamic> json) {
    return PurchaseReturnData(
      purchaseReturnId: json['purchaseReturnId'],
      purchaseDate: json['purchaseDate'],
      purNo: json['purNo'],
      billNo: json['billNo'],
      billDate: json['billDate'],
      medcineName: json['medcineName'] != null 
          ? List<String>.from(json['medcineName']) 
          : null,
      batchNo: json['batchNo'] != null 
          ? List<String>.from(json['batchNo']) 
          : null,
      expiryDates: json['expiryDates'] != null 
          ? List<String>.from(json['expiryDates']) 
          : null,
      quntity: json['quntity'] != null 
          ? List<int>.from(json['quntity']) 
          : null,
      packetOrPcs: json['packetOrPcs'],
      freeQuntity: json['freeQuntity'],
      rate: json['rate'] != null 
          ? List<double>.from(json['rate']) 
          : null,
      mrp: json['mrp'] != null 
          ? List<double>.from(json['mrp']) 
          : null,
      costPerPcs: json['costPerPcs']?.toDouble(),
      amount: json['amount'] != null 
          ? List<double>.from(json['amount']) 
          : null,
      itemDiscAmnt: json['itemDiscAmnt'] != null 
          ? List<double>.from(json['itemDiscAmnt']) 
          : null,
      taxId: json['taxId'] != null 
          ? List<int>.from(json['taxId']) 
          : null,
      netAmount: json['netAmount'] != null 
          ? List<double>.from(json['netAmount']) 
          : null,
      unit: json['unit'] != null 
          ? List<String>.from(json['unit']) 
          : null,
      supplierId: json['supplierId'],
      supplierName: json['supplierName'],
      supplieEmail: json['supplieEmail'],
      phoneNo: json['phoneNo'],
      discAmnt: json['discAmnt']?.toDouble(),
      totalAmount: json['totalAmount']?.toDouble(),
      payMode: json['payMode'],
      cgst: json['cgst']?.toDouble(),
      igst: json['igst']?.toDouble(),
      sgst: json['sgst']?.toDouble(),
      paid: json['paid']?.toDouble(),
      netAmnt: json['netAmnt']?.toDouble(),
      balance: json['balance']?.toDouble(),
      freight: json['freight']?.toDouble(),
      serviceName: json['serviceName'],
      otherCharges: json['otherCharges']?.toDouble(),
      hospitalService: json['hospitalService'],
      ewayBill: json['ewayBill'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'purchaseReturnId': purchaseReturnId ?? 0,
      'purchaseDate': purchaseDate,
      'purNo': purNo,
      'billNo': billNo,
      'billDate': billDate,
      'medcineName': medcineName,
      'batchNo': batchNo,
      'expiryDates': expiryDates,
      'quntity': quntity,
      'packetOrPcs': packetOrPcs,
      'freeQuntity': freeQuntity,
      'rate': rate,
      'mrp': mrp,
      'costPerPcs': costPerPcs,
      'amount': amount,
      'itemDiscAmnt': itemDiscAmnt,
      'taxId': taxId,
      'netAmount': netAmount,
      'unit': unit,
      'supplierId': supplierId,
      'supplierName': supplierName,
      'supplieEmail': supplieEmail,
      'phoneNo': phoneNo,
      'discAmnt': discAmnt,
      'totalAmount': totalAmount,
      'payMode': payMode,
      'cgst': cgst,
      'igst': igst,
      'sgst': sgst,
      'paid': paid,
      'netAmnt': netAmnt,
      'balance': balance,
      'freight': freight,
      'serviceName': serviceName,
      'otherCharges': otherCharges,
      'hospitalService': hospitalService,
      'ewayBill': ewayBill,
    };
  }
}

class MedicineReturnItem {
  final String? medicineName;
  final String? batchNo;
  final String? expiryDate;
  final int? quantity;
  final String? unit;
  final double? rate;
  final double? mrp;
  final double? itemDiscountAmount;
  final int? taxId;
  final double? netAmount;
  final double? amount;

  MedicineReturnItem({
    this.medicineName,
    this.batchNo,
    this.expiryDate,
    this.quantity,
    this.unit,
    this.rate,
    this.mrp,
    this.itemDiscountAmount,
    this.taxId,
    this.netAmount,
    this.amount,
  });

  Map<String, dynamic> toJson() {
    return {
      'medicineName': medicineName,
      'batchNo': batchNo,
      'expiryDate': expiryDate,
      'quantity': quantity,
      'unit': unit,
      'rate': rate,
      'mrp': mrp,
      'itemDiscountAmount': itemDiscountAmount,
      'taxId': taxId,
      'netAmount': netAmount,
      'amount': amount,
    };
  }
}
