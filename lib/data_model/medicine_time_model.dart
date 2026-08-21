class MedicineTimeResponse {
  List<MedicineTimeData>? data;
  String? message;
  int? status;

  MedicineTimeResponse({this.data, this.message, this.status});

  MedicineTimeResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <MedicineTimeData>[];
      json['data'].forEach((v) {
        data!.add(MedicineTimeData.fromJson(v));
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

class MedicineTimeData {
  int? medicineTimeMasterId;
  String? medicineTime;
  String? description;

  MedicineTimeData({this.medicineTimeMasterId, this.medicineTime, this.description});

  MedicineTimeData.fromJson(Map<String, dynamic> json) {
    medicineTimeMasterId = json['medicineTimeMasterId'];
    medicineTime = json['medicineTime'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['medicineTimeMasterId'] = medicineTimeMasterId;
    data['medicineTime'] = medicineTime;
    data['description'] = description;
    return data;
  }
}

