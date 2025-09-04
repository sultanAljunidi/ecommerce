abstract class ChangeProfileStates {}

class ChangeProfileInitial extends ChangeProfileStates {}

class ChangeProfileLoading extends ChangeProfileStates {}

class ChangeProfileSucess extends ChangeProfileStates {
  final String message;
  ChangeProfileSucess({required this.message});
}

class ChangeProfileError extends ChangeProfileStates {
  final String error;
  ChangeProfileError({required this.error});
}
