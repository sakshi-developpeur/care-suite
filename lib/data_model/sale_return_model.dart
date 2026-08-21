class SaleReturnResponse {
  String? message;
  int? status;
  List<SaleReturnData>? data;

  SaleReturnResponse({this.message, this.status, this.data});

  SaleReturnResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <SaleReturnData>[];
      json['data'].forEach((v) {
        data!.add(SaleReturnData.fromJson(v));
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

class SaleReturnData {
  int? saleReturnNo;
  String? saleCode;
  String? saleDate;
  String? customerType;
  String? customerName;
  String? doctorName;
  int? medicineId;
  double? discount;
  double? totalAmount;
  String? remark;
  double? cgst;
  double? sgst;
  double? igst;
  String? payMode;
  double? netAmnt;
  double? paid;
  double? balance;
  List<String>? batchNo;
  List<String>? expariyDates;
  List<int>? quantity;
  List<String>? packetOrPcs;
  List<double>? rate;
  List<String>? medicineNames;
  List<String>? packageOrNonPackage;

  SaleReturnData({
    this.saleReturnNo,
    this.saleCode,
    this.saleDate,
    this.customerType,
    this.customerName,
    this.doctorName,
    this.medicineId,
    this.discount,
    this.totalAmount,
    this.remark,
    this.cgst,
    this.sgst,
    this.igst,
    this.payMode,
    this.netAmnt,
    this.paid,
    this.balance,
    this.batchNo,
    this.expariyDates,
    this.quantity,
    this.packetOrPcs,
    this.rate,
    this.medicineNames,
    this.packageOrNonPackage,
  });

  SaleReturnData.fromJson(Map<String, dynamic> json) {
    saleReturnNo = json['saleReturnNo'];
    saleCode = json['saleCode'];
    saleDate = json['saleDate'];
    customerType = json['customerType'];
    customerName = json['customerName'];
    doctorName = json['doctorName'];
    medicineId = json['medicineId'];
    discount = json['discount']?.toDouble();
    totalAmount = json['totalAmount']?.toDouble();
    remark = json['remark'];
    cgst = json['cgst']?.toDouble();
    sgst = json['sgst']?.toDouble();
    igst = json['igst']?.toDouble();
    payMode = json['payMode'];
    netAmnt = json['netAmnt']?.toDouble();
    paid = json['paid']?.toDouble();
    balance = json['balance']?.toDouble();
    batchNo = json['batchNo']?.cast<String>();
    expariyDates = json['expariyDates']?.cast<String>();
    quantity = json['quantity']?.cast<int>();
    packetOrPcs = json['packetOrPcs']?.cast<String>();
    rate = json['rate']?.cast<double>();
    medicineNames = json['medicineNames']?.cast<String>();
    packageOrNonPackage = json['packageOrNonPackage']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['saleReturnNo'] = saleReturnNo;
    data['saleCode'] = saleCode;
    data['saleDate'] = saleDate;
    data['customerType'] = customerType;
    data['customerName'] = customerName;
    data['doctorName'] = doctorName;
    data['medicineId'] = medicineId;
    data['discount'] = discount;
    data['totalAmount'] = totalAmount;
    data['remark'] = remark;
    data['cgst'] = cgst;
    data['sgst'] = sgst;
    data['igst'] = igst;
    data['payMode'] = payMode;
    data['netAmnt'] = netAmnt;
    data['paid'] = paid;
    data['balance'] = balance;
    data['batchNo'] = batchNo;
    data['expariyDates'] = expariyDates;
    data['quantity'] = quantity;
    data['packetOrPcs'] = packetOrPcs;
    data['rate'] = rate;
    data['medicineNames'] = medicineNames;
    data['packageOrNonPackage'] = packageOrNonPackage;
    return data;
  }
}

// Model for individual medicine item in the sale return
class SaleReturnMedicineItem {
  String medicineName;
  String batchNo;
  String expiryDate;
  int quantity;
  String packetOrPcs;
  double rate;
  double amount;
  String? returnReason;

  SaleReturnMedicineItem({
    required this.medicineName,
    required this.batchNo,
    required this.expiryDate,
    required this.quantity,
    required this.packetOrPcs,
    required this.rate,
    required this.amount,
    this.returnReason,
  });

  Map<String, dynamic> toJson() {
    return {
      'medicineName': medicineName,
      'batchNo': batchNo,
      'expiryDate': expiryDate,
      'quantity': quantity,
      'packetOrPcs': packetOrPcs,
      'rate': rate,
      'amount': amount,
      'returnReason': returnReason,
    };
  }
}

// Model for customer data
class CustomerData {
  int? customerId;
  String? customerName;
  String? customerType;
  String? doctorName;
  String? phoneNo;
  String? address;
  String? email;

  CustomerData({
    this.customerId,
    this.customerName,
    this.customerType,
    this.doctorName,
    this.phoneNo,
    this.address,
    this.email,
  });

  CustomerData.fromJson(Map<String, dynamic> json) {
    customerId = json['customerId'];
    customerName = json['customerName'];
    customerType = json['customerType'];
    doctorName = json['doctorName'];
    phoneNo = json['phoneNo'];
    address = json['address'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customerId'] = customerId;
    data['customerName'] = customerName;
    data['customerType'] = customerType;
    data['doctorName'] = doctorName;
    data['phoneNo'] = phoneNo;
    data['address'] = address;
    data['email'] = email;
    return data;
  }
}

// Response models for dropdowns
class CustomerResponse {
  String? message;
  int? status;
  List<CustomerData>? data;

  CustomerResponse({this.message, this.status, this.data});

  CustomerResponse.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <CustomerData>[];
      json['data'].forEach((v) {
        data!.add(CustomerData.fromJson(v));
      });
    }
  }
}
