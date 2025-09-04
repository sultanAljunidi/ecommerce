class LoginResponseModel {
  final String email;
  final String phone;
  final String username;
  final String uid;

  LoginResponseModel(
      {required this.email,
      required this.phone,
      required this.username,
      required this.uid});

  factory LoginResponseModel.formJson(Map<String, dynamic>? data) {
    return LoginResponseModel(
        email: data?["email"],
        phone: data?['phone'],
        username: data?['username'],
        uid: data?['uid']);
  }
}
