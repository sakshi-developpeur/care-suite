class RoomMasterData {
  final int? roomwardId;
  final int? roomTypeId;
  final String? roomTypeName;
  final String? roomBedNo;
  final double? roomBedCharge;
  final bool? roomStatus;

  RoomMasterData({
    this.roomwardId,
    this.roomTypeId,
    this.roomTypeName,
    this.roomBedNo,
    this.roomBedCharge,
    this.roomStatus,
  });

  factory RoomMasterData.fromJson(Map<String, dynamic> json) {
    return RoomMasterData(
      roomwardId: json['roomwardId'],
      roomTypeId: json['roomTypeId'],
      roomTypeName: json['roomTypeName'],
      roomBedNo: json['roomBedNo'],
      roomBedCharge: json['roomBedCharge']?.toDouble(),
      roomStatus: json['roomStatus'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'roomwardId': roomwardId,
      'roomTypeId': roomTypeId,
      'roomTypeName': roomTypeName,
      'roomBedNo': roomBedNo,
      'roomBedCharge': roomBedCharge,
      'roomStatus': roomStatus,
    };
  }
}

class RoomMasterResponse {
  final List<RoomMasterData> data;
  final String message;
  final int status;

  RoomMasterResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory RoomMasterResponse.fromJson(Map<String, dynamic> json) {
    return RoomMasterResponse(
      data: (json['data'] as List)
          .map((item) => RoomMasterData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}
