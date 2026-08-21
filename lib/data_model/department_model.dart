class DepartmentResponse {
  List<DepartmentData>? data;
  String? message;
  int? status;

  DepartmentResponse({this.data, this.message, this.status});

  DepartmentResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <DepartmentData>[];
      json['data'].forEach((v) {
        data!.add(DepartmentData.fromJson(v));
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

class DepartmentData {
  int? deptId;
  String? grade;
  String? depName;
  String? description;
  bool? isActive;

  DepartmentData({this.deptId, this.grade, this.depName, this.description, this.isActive});

  DepartmentData.fromJson(Map<String, dynamic> json) {
    deptId = json['deptId'];
    grade = json['grade'];
    depName = json['depName'];
    description = json['description'];
    isActive = json['isActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['deptId'] = deptId;
    data['grade'] = grade;
    data['depName'] = depName;
    data['description'] = description;
    data['isActive'] = isActive;
    return data;
  }
}

