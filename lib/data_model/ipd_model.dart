class IpdResponse {
  List<IpdData>? content;
  int? pageNo;
  int? pageSize;
  int? totalElements;
  int? totalPages;
  bool? last;

  IpdResponse({
    this.content,
    this.pageNo,
    this.pageSize,
    this.totalElements,
    this.totalPages,
    this.last,
  });

  IpdResponse.fromJson(Map<String, dynamic> json) {
    if (json['content'] != null) {
      content = <IpdData>[];
      json['content'].forEach((v) {
        content!.add(IpdData.fromJson(v));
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
    if (content != null) {
      data['content'] = content!.map((v) => v.toJson()).toList();
    }
    data['pageNo'] = pageNo;
    data['pageSize'] = pageSize;
    data['totalElements'] = totalElements;
    data['totalPages'] = totalPages;
    data['last'] = last;
    return data;
  }
}

class IpdData {
  int? ipdId;
  int? drId;
  int? deptId;
  String? opdNo;
  String? ipdNo;
  String? admitDate;
  String? admitTime;
  String? patientName;
  String? fatherName;
  String? address;
  int? age;
  String? aadharNo;
  String? aayushmanIdNo;
  String? occupation;
  String? gender;
  String? maritalStatus;
  int? roomTypeId;
  int? roomwardId;
  String? payType;
  String? patientType;
  String? refBy;
  double? advance;
  bool? status;
  String? drName;
  String? deptName;
  String? roomTypeName;
  String? roomBedNo;
  String? mobileNo;
  int? insuranceId;
  String? insuranceCompnyName;

  IpdData({
    this.ipdId,
    this.drId,
    this.deptId,
    this.opdNo,
    this.ipdNo,
    this.admitDate,
    this.admitTime,
    this.patientName,
    this.fatherName,
    this.address,
    this.age,
    this.aadharNo,
    this.aayushmanIdNo,
    this.occupation,
    this.gender,
    this.maritalStatus,
    this.roomTypeId,
    this.roomwardId,
    this.payType,
    this.patientType,
    this.refBy,
    this.advance,
    this.status,
    this.drName,
    this.deptName,
    this.roomTypeName,
    this.roomBedNo,
    this.mobileNo,
    this.insuranceId,
    this.insuranceCompnyName,
  });

  IpdData.fromJson(Map<String, dynamic> json) {
    ipdId = json['ipdId'];
    drId = json['drId'];
    deptId = json['deptId'];
    opdNo = json['opdNo'];
    ipdNo = json['ipdNo'];
    admitDate = json['admitDate'];
    admitTime = json['admitTime'];
    patientName = json['patientName'];
    fatherName = json['fatherName'];
    address = json['address'];
    age = json['age'];
    aadharNo = json['aadharNo'];
    aayushmanIdNo = json['aayushmanIdNo'];
    occupation = json['occupation'];
    gender = json['gender'];
    maritalStatus = json['maritalStatus'];
    roomTypeId = json['roomTypeId'];
    roomwardId = json['roomwardId'];
    payType = json['payType'];
    patientType = json['patientType'];
    refBy = json['refBy'];
    advance = json['advance'];
    status = json['status'];
    drName = json['drName'];
    deptName = json['deptName'];
    roomTypeName = json['roomTypeName'];
    roomBedNo = json['roomBedNo'];
    mobileNo = json['mobileNo'];
    insuranceId = json['insuranceId'];
    insuranceCompnyName = json['insuranceCompnyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ipdId'] = ipdId;
    data['drId'] = drId;
    data['deptId'] = deptId;
    data['opdNo'] = opdNo;
    data['ipdNo'] = ipdNo;
    data['admitDate'] = admitDate;
    data['admitTime'] = admitTime;
    data['patientName'] = patientName;
    data['fatherName'] = fatherName;
    data['address'] = address;
    data['age'] = age;
    data['aadharNo'] = aadharNo;
    data['aayushmanIdNo'] = aayushmanIdNo;
    data['occupation'] = occupation;
    data['gender'] = gender;
    data['maritalStatus'] = maritalStatus;
    data['roomTypeId'] = roomTypeId;
    data['roomwardId'] = roomwardId;
    data['payType'] = payType;
    data['patientType'] = patientType;
    data['refBy'] = refBy;
    data['advance'] = advance;
    data['status'] = status;
    data['drName'] = drName;
    data['deptName'] = deptName;
    data['roomTypeName'] = roomTypeName;
    data['roomBedNo'] = roomBedNo;
    data['mobileNo'] = mobileNo;
    data['insuranceId'] = insuranceId;
    data['insuranceCompnyName'] = insuranceCompnyName;
    return data;
  }
}
