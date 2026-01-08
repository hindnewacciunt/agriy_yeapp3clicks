class LoginModel {
  String? u5;
  String? u7;

  LoginModel({this.u5, this.u7});

  LoginModel.fromJson(Map<String, dynamic> json) {
    u5 = json['u5'];
    u7 = json['u7'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['u5'] = u5;
    data['u7'] = u7;
    return data;
  }
}
