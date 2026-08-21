class ShiftMasterData {
  final int? shiftId;
  final String? shiftName;
  final String? shiftCreatedDate;
  final String? shiftTimeTable;
  final String? shifTimeStart;
  final String? shiftTimeEnd;

  ShiftMasterData({
    this.shiftId,
    this.shiftName,
    this.shiftCreatedDate,
    this.shiftTimeTable,
    this.shifTimeStart,
    this.shiftTimeEnd,
  });

  factory ShiftMasterData.fromJson(Map<String, dynamic> json) {
    return ShiftMasterData(
      shiftId: json['shiftId'],
      shiftName: json['shiftName'],
      shiftCreatedDate: json['shiftCreatedDate'],
      shiftTimeTable: json['shiftTimeTable'],
      shifTimeStart: json['shifTimeStart'],
      shiftTimeEnd: json['shiftTimeEnd'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'shiftId': shiftId,
      'shiftName': shiftName,
      'shiftCreatedDate': shiftCreatedDate,
      'shiftTimeTable': shiftTimeTable,
      'shifTimeStart': shifTimeStart,
      'shiftTimeEnd': shiftTimeEnd,
    };
  }
}

class ShiftMasterResponse {
  final List<ShiftMasterData> data;
  final String message;
  final int status;

  ShiftMasterResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory ShiftMasterResponse.fromJson(Map<String, dynamic> json) {
    return ShiftMasterResponse(
      data: (json['data'] as List)
          .map((item) => ShiftMasterData.fromJson(item))
          .toList(),
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}
