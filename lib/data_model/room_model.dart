class RoomTypeResponse {
  List<RoomTypeData>? data;
  String? message;
  int? status;

  RoomTypeResponse({this.data, this.message, this.status});

  RoomTypeResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <RoomTypeData>[];
      json['data'].forEach((v) {
        data!.add(RoomTypeData.fromJson(v));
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

class RoomTypeData {
  int? roomTypeId;
  String? roomTypeName;
  String? description;
  int? roomwardId;
  String? roomBedNo;
  double? roomBedCharge;
  bool? roomStatus;

  RoomTypeData({
    this.roomTypeId,
    this.roomTypeName,
    this.description,
    this.roomwardId,
    this.roomBedNo,
    this.roomBedCharge,
    this.roomStatus,
  });

  RoomTypeData.fromJson(Map<String, dynamic> json) {
    roomTypeId = json['roomTypeId'];
    roomTypeName = json['roomTypeName'];
    description = json['description'];
    roomwardId = json['roomwardId'];
    roomBedNo = json['roomBedNo'];
    roomBedCharge = json['roomBedCharge'];
    roomStatus = json['roomStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['roomTypeId'] = roomTypeId;
    data['roomTypeName'] = roomTypeName;
    data['description'] = description;
    data['roomwardId'] = roomwardId;
    data['roomBedNo'] = roomBedNo;
    data['roomBedCharge'] = roomBedCharge;
    data['roomStatus'] = roomStatus;
    return data;
  }
}
