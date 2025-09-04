import 'package:ecommerce/core/theam/app_images.dart';
import 'package:ecommerce/core/theam/app_padding.dart';
import 'package:ecommerce/core/widgets/buttoms/custom_button.dart';
import 'package:ecommerce/core/widgets/loading/custom_loading_widget.dart';
import 'package:ecommerce/core/widgets/textField/custom_text_field.dart';
import 'package:ecommerce/core/widgets/toast_message/toast_message.dart';
import 'package:ecommerce/featchers/change_password/view_model/cubit.dart';
import 'package:ecommerce/featchers/change_password/view_model/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => ChangePasswordCubit(),
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.grey,
            centerTitle: false,
            title: Row(
              children: [
                Text(
                  'Change Password',
                  style: TextStyle(
                      color: const Color.fromARGB(255, 8, 69, 120),
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 50),
                Lottie.asset(
                  AppImages.settingLogo,
                  height: 70,
                  width: 70,
                ),
              ],
            ),
          ),
          body: Padding(
            padding: AppPadding.allPadding,
            child: SingleChildScrollView(
              child: BlocListener<ChangePasswordCubit, ChangePasswordStates>(
                listener: (context, state) {
                  if (state is ChangePasswordLoading) {
                    CustomDialogLoadingWidget.show(context);
                  } else if (state is ChangePasswordError) {
                    Navigator.pop(context);
                    ToastMessage.showErrorMessage(context, state.error);
                  } else if (state is ChangePasswordSucess) {
                    Navigator.pop(context);
                    Navigator.pop(context);
                    ToastMessage.showSuccessMessage(context, state.message);
                  }
                },
                child: Builder(builder: (context) {
                  return Form(
                    key: context.read<ChangePasswordCubit>().formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 20),
                        CustomTextField(
                            label: 'Old Password',
                            validator: (password) {
                              if (password?.isEmpty ?? true) {
                                return 'Please Enter your Password :';
                              }
                              return null;
                            },
                            obscureText: true,
                            controller: context
                                .read<ChangePasswordCubit>()
                                .oldPasswordController,
                            hintText: 'Enter Your Old Password :'),
                        SizedBox(height: 20),
                        CustomTextField(
                            label: 'New Password',
                            validator: (password) {
                              if (password?.isEmpty ?? true) {
                                return 'Please Enter your Password :';
                              } else if ((password?.length ?? 0) < 6) {
                                return 'Password must be at least 6 characters :';
                              }
                              return null;
                            },
                            obscureText: true,
                            controller: context
                                .read<ChangePasswordCubit>()
                                .newPasswordController,
                            hintText: 'Enter Your New Password :'),
                        SizedBox(height: 60),
                        CustomButton(
                            text: 'Confirm',
                            onTap: () {
                              context
                                  .read<ChangePasswordCubit>()
                                  .changePassword();
                            }),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
        ));
  }
}
