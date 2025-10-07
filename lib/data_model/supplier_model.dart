class SupplierResponse {
  List<SupplierData>? data;
  String? message;
  int? status;

  SupplierResponse({this.data, this.message, this.status});

  SupplierResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <SupplierData>[];
      json['data'].forEach((v) {
        data!.add(SupplierData.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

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
    data['openBalance'] = openBalance?.toInt() ?? 0;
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
