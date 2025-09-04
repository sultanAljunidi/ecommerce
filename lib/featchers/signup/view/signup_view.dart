import 'package:ecommerce/core/theam/app_images.dart';
import 'package:ecommerce/core/theam/app_padding.dart';
import 'package:ecommerce/core/widgets/buttoms/custom_button.dart';
import 'package:ecommerce/core/widgets/loading/custom_loading_widget.dart';
import 'package:ecommerce/core/widgets/snakbar/custom_snak_bar.dart';
import 'package:ecommerce/core/widgets/textField/custom_text_field.dart';
import 'package:ecommerce/featchers/Login/view/login_view.dart';
import 'package:ecommerce/featchers/signup/view_model/signup_cubit.dart';
import 'package:ecommerce/featchers/signup/view_model/signup_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignupCubit(),
      child: Center(
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (_) => const LoginView()));
              },
            ),
          ),
          body: Padding(
            padding: AppPadding.allPadding,
            child: Center(
              child: SizedBox(
                child: Padding(
                  padding: AppPadding.allPadding,
                  child: SingleChildScrollView(
                    child: BlocListener<SignupCubit, SignupStates>(
                      listener: (context, state) {
                        if (state is SignupLoadingState) {
                          CustomDialogLoadingWidget.show(context);
                        }
                        if (state is SignupErrorState) {
                          Navigator.pop(context);
                          CustomSnakBar.show(context, message: state.error);
                        } else if (state is SignupSucessState) {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const LoginView()));
                        }
                      },
                      child: Builder(builder: (context) {
                        return Form(
                          key: context.read<SignupCubit>().formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // const SizedBox(height: 10),
                              Center(
                                child: Column(
                                  children: [
                                    const Text(
                                      'Welcome to ShopeEase',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'Discover amazing deals & shope effortles!',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                    Lottie.asset(
                                      AppImages.loginLogo,
                                      width:
                                          MediaQuery.of(context).size.width / 2,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 10),
                              CustomTextField(
                                controller: context
                                    .read<SignupCubit>()
                                    .usernameController,
                                label: 'User Name',
                                hintText: 'Enter your name :',
                                validator: (username) {
                                  if (username?.isEmpty ?? true) {
                                    return 'Please enter your user name:';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 10),
                              CustomTextField(
                                controller:
                                    context.read<SignupCubit>().phoneController,
                                label: 'Phone ',
                                hintText: 'Enter your Phone :',
                                keyboardType: TextInputType.phone,
                                maxLength: 10,
                                validator: (phone) {
                                  if (phone?.isEmpty ?? true) {
                                    return 'Please Enter your phone number';
                                  } else if (!((phone?.length ?? 0) == 10)) {
                                    return 'Please Enter a valid number  ';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 5),
                              CustomTextField(
                                controller:
                                    context.read<SignupCubit>().emailController,
                                label: 'Email',
                                hintText: 'Enter your Email :',
                                validator: (email) {
                                  String Pattern =
                                      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
                                  RegExp regex = RegExp(Pattern);
                                  if (email?.isEmpty ?? true) {
                                    return 'Please enter your email';
                                  } else if (!regex.hasMatch(email ?? '')) {
                                    return 'Please enter a valid email';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 10),
                              CustomTextField(
                                controller: context
                                    .read<SignupCubit>()
                                    .passwordController,
                                label: 'Password',
                                obscureText: true,
                                hintText: 'Enter your Password :',
                                validator: (password) {
                                  if (password?.isEmpty ?? true) {
                                    return 'Please Enter your Password :';
                                  } else if ((password?.length ?? 0) < 6) {
                                    return 'Password must be at least 6 characters :';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 10),
                              CustomTextField(
                                controller: context
                                    .read<SignupCubit>()
                                    .confirmController,
                                label: 'Confirm password',
                                hintText: 'Again password :',
                                obscureText: true,
                                validator: (confirmPassword) {
                                  if (confirmPassword?.isEmpty ?? true) {
                                    return 'Please enter your Confirm Password';
                                  } else if (confirmPassword !=
                                      context
                                          .read<SignupCubit>()
                                          .passwordController
                                          .text) {
                                    return 'password do not march :';
                                  }
                                  return null;
                                },
                              ),
                              const Divider(height: 20, color: Colors.grey),
                              CustomButton(
                                  text: 'Create Account',
                                  onTap: () {
                                    context.read<SignupCubit>().createAccount();
                                  })
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
