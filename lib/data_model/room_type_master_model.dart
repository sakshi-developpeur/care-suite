class RoomTypeMasterData {
  final int? roomTypeId;
  final String? roomTypeName;
  final String? description;

  RoomTypeMasterData({
    this.roomTypeId,
    this.roomTypeName,
    this.description,
  });

  factory RoomTypeMasterData.fromJson(Map<String, dynamic> json) {
    return RoomTypeMasterData(
      roomTypeId: json['roomTypeId'],
      roomTypeName: json['roomTypeName'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'roomTypeId': roomTypeId,
      'roomTypeName': roomTypeName,
      'description': description,
    };
  }
}

class RoomTypeMasterResponse {
  final List<RoomTypeMasterData> data;
  final String message;
  final int status;

  RoomTypeMasterResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory RoomTypeMasterResponse.fromJson(Map<String, dynamic> json) {
    return RoomTypeMasterResponse(
      data: (json['data'] as List)
          .map((item) => RoomTypeMasterData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}
