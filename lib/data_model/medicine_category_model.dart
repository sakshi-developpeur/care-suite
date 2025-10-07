class MedicineCategoryResponse {
  List<MedicineCategoryData>? data;
  String? message;
  int? status;

  MedicineCategoryResponse({this.data, this.message, this.status});

  MedicineCategoryResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <MedicineCategoryData>[];
      json['data'].forEach((v) {
        data!.add(MedicineCategoryData.fromJson(v));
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

class MedicineCategoryData {
  int? medicineCategoryId;
  String? categoryName;

  MedicineCategoryData({this.medicineCategoryId, this.categoryName});

  MedicineCategoryData.fromJson(Map<String, dynamic> json) {
    medicineCategoryId = json['medicineCategoryId'];
    categoryName = json['categoryName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['medicineCategoryId'] = medicineCategoryId;
    data['categoryName'] = categoryName;
    return data;
  }
}
