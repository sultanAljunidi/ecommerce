import 'package:ecommerce/core/extinsion/form_key_extinsion.dart';
import 'package:ecommerce/core/local/user_data.dart';
import 'package:ecommerce/featchers/change_profile/repo/change_profile_repo.dart';
import 'package:ecommerce/featchers/change_profile/view_model/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangeProfileCubit extends Cubit<ChangeProfileStates> {
  final _changeProfileRepo = ChangeProfileRepo();
  ChangeProfileCubit() : super(ChangeProfileInitial());
  final userNameController = TextEditingController();
  final phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void getDefaultData() async {
    userNameController.text = UserDataService.username ?? '';
    phoneController.text = UserDataService.phone ?? '';
  }

  void updateProfileData() async {
    if (formKey.isValid()) {
      emit(ChangeProfileLoading());
      final result = await _changeProfileRepo.updateProfileData(
          userNameController.text, phoneController.text);
      result.fold((error) => emit(ChangeProfileError(error: error)),
          (_) => emit(ChangeProfileSucess(message: 'Updated successfully')));
    }
  }
}
