import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/local/user_data.dart';
import 'package:ecommerce/featchers/Login/repo/login_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChangePasswordRepo {
  // ignore: unused_field
  final _loginRepo = LoginRepo();
  Future<Either<String, String>> changePassword(
      String newPassword, String oldPassword) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: UserDataService.email ?? '', password: oldPassword);

      await FirebaseAuth.instance.currentUser?.updatePassword(newPassword);
      return const Right('Change password successfully');
    } on FirebaseAuthException catch (_) {
      return const Left('Old password is not correct!!');
    }
  }
}
