class HsnResponse {
  List<HsnData>? data;
  String? message;
  int? status;

  HsnResponse({this.data, this.message, this.status});

  HsnResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <HsnData>[];
      json['data'].forEach((v) {
        data!.add(HsnData.fromJson(v));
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

class HsnData {
  int? hsnIdLong;
  String? hsnCodeString;
  String? hsnNameString;
  String? hsnShortNameString;

  HsnData({this.hsnIdLong, this.hsnCodeString, this.hsnNameString, this.hsnShortNameString});

  HsnData.fromJson(Map<String, dynamic> json) {
    hsnIdLong = json['hsnIdLong'];
    hsnCodeString = json['hsnCodeString'];
    hsnNameString = json['hsnNameString'];
    hsnShortNameString = json['hsnShortNameString'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['hsnIdLong'] = hsnIdLong;
    data['hsnCodeString'] = hsnCodeString;
    data['hsnNameString'] = hsnNameString;
    data['hsnShortNameString'] = hsnShortNameString;
    return data;
  }
}
