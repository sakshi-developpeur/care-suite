class LoginModel {
  String? accessToken;
  String? tokenType;
  String? role;
  int? id;
  String? name;
  String? userName;
  String? email;

  LoginModel({
    this.accessToken,
    this.tokenType,
    this.role,
    this.id,
    this.name,
    this.userName,
    this.email,
  });

  LoginModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['accessToken'];
    tokenType = json['tokenType'];
    // Support role value coming in any case; persist as-is here
    role = json['role'];
    // Accept either id or userId from backend
    id = json['id'] ?? json['userId'];
    name = json['name'];
    userName = json['userName'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['accessToken'] = accessToken;
    data['tokenType'] = tokenType;
    data['role'] = role;
    data['id'] = id;
    data['name'] = name;
    data['userName'] = userName;
    data['email'] = email;
    return data;
  }
}
