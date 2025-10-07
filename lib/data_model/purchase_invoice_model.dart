class PurchaseInvoiceResponse {
  String? message;
  int? status;
  List<PurchaseInvoiceData>? data;

  PurchaseInvoiceResponse({this.message, this.status, this.data});

  PurchaseInvoiceResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <PurchaseInvoiceData>[];
      json['data'].forEach((v) {
        data!.add(PurchaseInvoiceData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PurchaseInvoiceData {
  int? purchaseId;
  String? purchaseDate;
  String? purNo;
  String? billNo;
  String? billDate;
  List<String>? medcineName;
  List<String>? batchNo;
  List<String>? expiryDates;
  List<int>? quntity;
  String? packetOrPcs;
  int? freeQuntity;
  List<double>? rate;
  List<double>? mrp;
  double? costPerPcs;
  List<double>? amount;
  List<double>? itemDiscAmnt;
  List<int?>? taxId;
  List<double>? netAmount;
  List<String>? unit;
  int? supplierId;
  String? supplierName;
  String? supplieEmail;
  String? phoneNo;
  double? discAmnt;
  double? totalAmount;
  String? payMode;
  double? cgst;
  double? igst;
  double? sgst;
  double? paid;
  double? netAmnt;
  double? balance;
  double? freight;
  String? serviceName;
  double? otherCharges;
  String? hospitalService;
  String? ewayBill;

  PurchaseInvoiceData({
    this.purchaseId,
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

  PurchaseInvoiceData.fromJson(Map<String, dynamic> json) {
    purchaseId = json['purchaseId'];
    purchaseDate = json['purchaseDate'];
    purNo = json['purNo'];
    billNo = json['billNo'];
    billDate = json['billDate'];
    medcineName = json['medcineName']?.cast<String>();
    batchNo = json['batchNo']?.cast<String>();
    expiryDates = json['expiryDates']?.cast<String>();
    quntity = json['quntity']?.cast<int>();
    packetOrPcs = json['packetOrPcs'];
    freeQuntity = json['freeQuntity'];
    rate = json['rate']?.cast<double>();
    mrp = json['mrp']?.cast<double>();
    costPerPcs = json['costPerPcs'];
    amount = json['amount']?.cast<double>();
    itemDiscAmnt = json['itemDiscAmnt']?.cast<double>();
    taxId = json['taxId']?.cast<int?>();
    netAmount = json['netAmount']?.cast<double>();
    unit = json['unit']?.cast<String>();
    supplierId = json['supplierId'];
    supplierName = json['supplierName'];
    supplieEmail = json['supplieEmail'];
    phoneNo = json['phoneNo'];
    discAmnt = json['discAmnt'];
    totalAmount = json['totalAmount'];
    payMode = json['payMode'];
    cgst = json['cgst'];
    igst = json['igst'];
    sgst = json['sgst'];
    paid = json['paid'];
    netAmnt = json['netAmnt'];
    balance = json['balance'];
    freight = json['freight'];
    serviceName = json['serviceName'];
    otherCharges = json['otherCharges'];
    hospitalService = json['hospitalService'];
    ewayBill = json['ewayBill'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['purchaseId'] = purchaseId;
    data['purchaseDate'] = purchaseDate;
    data['purNo'] = purNo;
    data['billNo'] = billNo;
    data['billDate'] = billDate;
    data['medcineName'] = medcineName;
    data['batchNo'] = batchNo;
    data['expiryDates'] = expiryDates;
    data['quntity'] = quntity;
    data['packetOrPcs'] = packetOrPcs;
    data['freeQuntity'] = freeQuntity;
    data['rate'] = rate;
    data['mrp'] = mrp;
    data['costPerPcs'] = costPerPcs;
    data['amount'] = amount;
    data['itemDiscAmnt'] = itemDiscAmnt;
    data['taxId'] = taxId;
    data['netAmount'] = netAmount;
    data['unit'] = unit;
    data['supplierId'] = supplierId;
    data['supplierName'] = supplierName;
    data['supplieEmail'] = supplieEmail;
    data['phoneNo'] = phoneNo;
    data['discAmnt'] = discAmnt;
    data['totalAmount'] = totalAmount;
    data['payMode'] = payMode;
    data['cgst'] = cgst;
    data['igst'] = igst;
    data['sgst'] = sgst;
    data['paid'] = paid;
    data['netAmnt'] = netAmnt;
    data['balance'] = balance;
    data['freight'] = freight;
    data['serviceName'] = serviceName;
    data['otherCharges'] = otherCharges;
    data['hospitalService'] = hospitalService;
    data['ewayBill'] = ewayBill;
    return data;
  }
}

// Model for individual medicine item in the invoice
class MedicineItem {
  String medicineName;
  String batchNo;
  String expiryDate;
  int quantity;
  String unit;
  double rate;
  double mrp;
  double itemDiscountAmount;
  int? taxId;
  double netAmount;
  double amount;

  MedicineItem({
    required this.medicineName,
    required this.batchNo,
    required this.expiryDate,
    required this.quantity,
    required this.unit,
    required this.rate,
    required this.mrp,
    required this.itemDiscountAmount,
    this.taxId,
    required this.netAmount,
    required this.amount,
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

// Model for supplier data
class SupplierData {
  int? supplierId;
  String? supplierName;
  String? supplieEmail;
  String? address;
  String? phoneNo;
  String? pinCode;
  String? state;
  String? city;
  double? openBalance;
  String? date;
  String? gstIN;
  String? paymentMethod;
  String? accountNo;
  String? ifscCode;
  String? bankName;
  String? supplierType;

  SupplierData({
    this.supplierId,
    this.supplierName,
    this.supplieEmail,
    this.address,
    this.phoneNo,
    this.pinCode,
    this.state,
    this.city,
    this.openBalance,
    this.date,
    this.gstIN,
    this.paymentMethod,
    this.accountNo,
    this.ifscCode,
    this.bankName,
    this.supplierType,
  });

  SupplierData.fromJson(Map<String, dynamic> json) {
    supplierId = json['supplierId'];
    supplierName = json['supplierName'];
    supplieEmail = json['supplieEmail'];
    address = json['address'];
    phoneNo = json['phoneNo'];
    pinCode = json['pinCode'];
    state = json['state'];
    city = json['city'];
    openBalance = json['openBalance']?.toDouble();
    date = json['date'];
    gstIN = json['gstIN'];
    paymentMethod = json['paymentMethod'];
    accountNo = json['accountNo'];
    ifscCode = json['ifscCode'];
    bankName = json['bankName'];
    supplierType = json['supplierType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['supplierId'] = supplierId;
    data['supplierName'] = supplierName;
    data['supplieEmail'] = supplieEmail;
    data['address'] = address;
    data['phoneNo'] = phoneNo;
    data['pinCode'] = pinCode;
    data['state'] = state;
    data['city'] = city;
    data['openBalance'] = openBalance;
    data['date'] = date;
    data['gstIN'] = gstIN;
    data['paymentMethod'] = paymentMethod;
    data['accountNo'] = accountNo;
    data['ifscCode'] = ifscCode;
    data['bankName'] = bankName;
    data['supplierType'] = supplierType;
    return data;
  }
}

// Model for tax data
class TaxData {
  int? taxId;
  double? tax;
  String? status;

  TaxData({this.taxId, this.tax, this.status});

  TaxData.fromJson(Map<String, dynamic> json) {
    taxId = json['taxId'];
    tax = json['tax']?.toDouble();
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['taxId'] = taxId;
    data['tax'] = tax;
    data['status'] = status;
    return data;
  }
}

// Response models for dropdowns
class SupplierResponse {
  String? message;
  int? status;
  List<SupplierData>? data;

  SupplierResponse({this.message, this.status, this.data});

  SupplierResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <SupplierData>[];
      json['data'].forEach((v) {
        data!.add(SupplierData.fromJson(v));
      });
    }
  }
}

class TaxResponse {
  String? message;
  int? status;
  List<TaxData>? data;

  TaxResponse({this.message, this.status, this.data});

  TaxResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <TaxData>[];
      json['data'].forEach((v) {
        data!.add(TaxData.fromJson(v));
      });
    }
  }
}
