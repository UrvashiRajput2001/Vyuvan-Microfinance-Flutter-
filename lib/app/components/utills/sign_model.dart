class SignupModel {
  String? token;
  String? userId;

  SignupModel({this.token, this.userId});

  SignupModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    userId = json['user_Id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['token'] = this.token;
    data['user_Id'] = this.userId;

    return data;
  }
}