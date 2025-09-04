import 'package:ecommerce/core/extinsion/form_key_extinsion.dart';
import 'package:ecommerce/featchers/Login/repo/login_repo.dart';
import 'package:ecommerce/featchers/login/view_model/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialStates());
  final _loginRepo = LoginRepo();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void login() async {
    if (formKey.isValid()) {
      emit(LoginLoadingStates());
      final result = await _loginRepo.loginRequest(
          email: emailController.text, password: passwordController.text);
      result.fold(
        (error) => emit(LoginErroStates(error: error)),
        (user) => emit(LoginSucessStates()),
      );
    }
  }
}
