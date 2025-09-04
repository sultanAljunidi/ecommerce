import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/local/local_storage_service.dart';
import 'package:ecommerce/core/local/user_data.dart';
import 'package:ecommerce/featchers/Login/model/login_response_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginRepo {
  Future<Either<String, LoginResponseModel>> loginRequest({
    required String email,
    required String password,
  }) async {
    try {
      final result = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      // result.user?.emailVerified; is You need to verify your email
      final loginResponseModel = await getUserData(uid: result.user?.uid ?? '');
      return Right(loginResponseModel);
    } on FirebaseAuthException catch (e) {
      return left(e.message ?? '');
    }
  }

  Future<LoginResponseModel> getUserData({required String uid}) async {
    final snapshot =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();
    final userData = snapshot.data();
    log('userData : $userData');
    LoginResponseModel loginResponseModel =
        LoginResponseModel.formJson(userData);
    //save user data local database
    await LocalStorageService.instance.setUserData(loginResponseModel);
    UserDataService.setUserData(loginResponseModel);
    return loginResponseModel;
  }
}
