class PatientResponse {
  List<PatientData>? patientData;
  int? pageNo;
  int? pageSize;
  int? totalElements;
  int? totalPages;
  bool? last;

  PatientResponse({
    this.patientData,
    this.pageNo,
    this.pageSize,
    this.totalElements,
    this.totalPages,
    this.last,
  });

  PatientResponse.fromJson(Map<String, dynamic> json) {
    if (json['content'] != null) {
      patientData = <PatientData>[];
      json['content'].forEach((v) {
        patientData!.add(PatientData.fromJson(v));
      });
    }
    pageNo = json['pageNo'];
    pageSize = json['pageSize'];
    totalElements = json['totalElements'];
    totalPages = json['totalPages'];
    last = json['last'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (patientData != null) {
      data['content'] = patientData!.map((v) => v.toJson()).toList();
    }
    data['pageNo'] = pageNo;
    data['pageSize'] = pageSize;
    data['totalElements'] = totalElements;
    data['totalPages'] = totalPages;
    data['last'] = last;
    return data;
  }
}

class PatientData {
  int? patId;
  String? opdNo;
  String? patientName;
  String? fatherName;
  String? address;
  String? mobileNo;
  int? age;
  int? waitingNo;
  String? occupation;
  String? gender;
  String? maritalStatus;
  String? patientType;
  String? refBy;
  String? aadharNo;
  String? aayushmanIdNo;
  int? drId;
  int? deptId;
  String? symptoms;
  String? payType;
  double? fee;
  double? discount;
  double? netAmount;
  String? drName;
  String? depName;
  String? entryDate;

  PatientData({
    this.patId,
    this.opdNo,
    this.patientName,
    this.fatherName,
    this.address,
    this.mobileNo,
    this.age,
    this.waitingNo,
    this.occupation,
    this.gender,
    this.maritalStatus,
    this.patientType,
    this.refBy,
    this.aadharNo,
    this.aayushmanIdNo,
    this.drId,
    this.deptId,
    this.symptoms,
    this.payType,
    this.fee,
    this.discount,
    this.netAmount,
    this.drName,
    this.depName,
    this.entryDate,
  });

  PatientData.fromJson(Map<String, dynamic> json) {
    patId = json['patId'];
    opdNo = json['opdNo'];
    patientName = json['patientName'];
    fatherName = json['fatherName'];
    address = json['address'];
    mobileNo = json['mobileNo'];
    age = json['age'];
    waitingNo = json['waitingNo'];
    occupation = json['occupation'];
    gender = json['gender'];
    maritalStatus = json['maritalStatus'];
    patientType = json['patientType'];
    refBy = json['refBy'];
    aadharNo = json['aadharNo'];
    aayushmanIdNo = json['aayushmanIdNo'];
    drId = json['drId'];
    deptId = json['deptId'];
    symptoms = json['symptoms'];
    payType = json['payType'];
    fee = json['fee'];
    discount = json['discount'];
    netAmount = json['netAmount'];
    drName = json['drName'];
    depName = json['depName'];
    entryDate = json['entryDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['patId'] = patId;
    data['opdNo'] = opdNo;
    data['patientName'] = patientName;
    data['fatherName'] = fatherName;
    data['address'] = address;
    data['mobileNo'] = mobileNo;
    data['age'] = age;
    data['waitingNo'] = waitingNo;
    data['occupation'] = occupation;
    data['gender'] = gender;
    data['maritalStatus'] = maritalStatus;
    data['patientType'] = patientType;
    data['refBy'] = refBy;
    data['aadharNo'] = aadharNo;
    data['aayushmanIdNo'] = aayushmanIdNo;
    data['drId'] = drId;
    data['deptId'] = deptId;
    data['symptoms'] = symptoms;
    data['payType'] = payType;
    data['fee'] = fee;
    data['discount'] = discount;
    data['netAmount'] = netAmount;
    data['drName'] = drName;
    data['depName'] = depName;
    data['entryDate'] = entryDate;
    return data;
  }
}
