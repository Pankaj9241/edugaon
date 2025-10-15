class ApiModel {
  int? id;
  String? userName;
  String? email;
  String? password;
  ApiModel(this.userName, this.email, this.password);
  static ApiModel getToModel(Map<String, dynamic> data) {
    return ApiModel(data["userName"], data["email"], data["password"]);
  }
}
