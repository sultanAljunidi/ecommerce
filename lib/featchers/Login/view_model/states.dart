abstract class LoginStates {}

class LoginInitialStates extends LoginStates {}

class LoginLoadingStates extends LoginStates {}

class LoginErroStates extends LoginStates {
  final String error;
  LoginErroStates({required this.error});
}

class LoginSucessStates extends LoginStates {}
