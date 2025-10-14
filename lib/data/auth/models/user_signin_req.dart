//The model class for the user signin request

class UserSigninReq {
  String ? email;
  String ? password;

  UserSigninReq({
    required this.email,
    this.password
  });
}