import 'package:ecommerce/core/theam/app_images.dart';
import 'package:ecommerce/core/theam/app_padding.dart';
import 'package:ecommerce/core/widgets/buttoms/custom_button.dart';
import 'package:ecommerce/core/widgets/loading/custom_loading_widget.dart';
import 'package:ecommerce/core/widgets/textField/custom_text_field.dart';
import 'package:ecommerce/core/widgets/toast_message/toast_message.dart';
import 'package:ecommerce/featchers/change_profile/view_model/cubit.dart';
import 'package:ecommerce/featchers/change_profile/view_model/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class ChangeProfileView extends StatelessWidget {
  const ChangeProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChangeProfileCubit()..getDefaultData(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.grey,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Change Profile',
                style: TextStyle(
                    color: const Color.fromARGB(255, 8, 69, 120),
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(width: 70),
              Lottie.asset(
                AppImages.settingLogo,
                height: 70,
                width: 70,
              ),
            ],
          ),
          centerTitle: true,
        ),
        body: BlocListener<ChangeProfileCubit, ChangeProfileStates>(
          listener: (context, state) {
            if (state is ChangeProfileLoading) {
              CustomDialogLoadingWidget.show(context);
            } else if (state is ChangeProfileSucess) {
              Navigator.pop(context);
              Navigator.pop(context);
              ToastMessage.showSuccessMessage(context, state.message);
            } else if (state is ChangeProfileError) {
              Navigator.pop(context);
              ToastMessage.showErrorMessage(context, state.error);
            }
          },
          child: Padding(
            padding: AppPadding.allPadding,
            child: SingleChildScrollView(
              child: Builder(builder: (context) {
                return Form(
                  key: context.read<ChangeProfileCubit>().formKey,
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      CustomTextField(
                          controller: context
                              .read<ChangeProfileCubit>()
                              .userNameController,
                          validator: (username) {
                            if (username!.isEmpty) {
                              return 'Please Enter User UserName';
                            }
                            return null;
                          },
                          label: 'User Name',
                          hintText: 'Enter Your User Name :'),
                      SizedBox(height: 20),
                      CustomTextField(
                          controller: context
                              .read<ChangeProfileCubit>()
                              .phoneController,
                          validator: (phone) {
                            if (phone?.isEmpty ?? true) {
                              return 'Please Enter your phone number';
                            } else if (!((phone?.length ?? 0) == 10)) {
                              return 'Please Enter a valid number  ';
                            }
                            return null;
                          },
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          label: 'phone',
                          hintText: 'Enter Your phone :'),
                      SizedBox(height: 20),
                      CustomButton(
                          text: 'Save',
                          onTap: () {
                            context
                                .read<ChangeProfileCubit>()
                                .updateProfileData();
                          }),
                    ],
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
