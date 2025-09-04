import 'package:ecommerce/core/theam/app_images.dart';
import 'package:ecommerce/core/theam/app_padding.dart';
import 'package:ecommerce/core/widgets/buttoms/custom_button.dart';
import 'package:ecommerce/core/widgets/loading/custom_loading_widget.dart';
import 'package:ecommerce/core/widgets/snakbar/custom_snak_bar.dart';
import 'package:ecommerce/core/widgets/textField/custom_text_field.dart';
import 'package:ecommerce/featchers/login/view_model/cubit.dart';
import 'package:ecommerce/featchers/login/view_model/states.dart';
import 'package:ecommerce/featchers/nav_bar/nav_bar_view.dart';
import 'package:ecommerce/featchers/signup/view/signup_view.dart';
import 'package:ecommerce/featchers/welcome/view/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
part 'widgets/login_form.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (_) => const WelcomePage()));
            },
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: SizedBox(
                    child: Padding(
                      padding: AppPadding.allPadding,
                      child: BlocListener<LoginCubit, LoginStates>(
                        listener: (context, state) => _handleLoginState(state),
                        child: _LoginFormWidget(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleLoginState(LoginStates state) {
    if (state is LoginSucessStates) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => NavBarView()));
    } else if (state is LoginErroStates) {
      Navigator.pop(context);
      CustomSnakBar.show(context, message: state.error);
    } else if (state is LoginLoadingStates) {
      CustomDialogLoadingWidget.show(context);
    }
  }
}
