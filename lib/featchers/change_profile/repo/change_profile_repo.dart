import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/local/local_storage_service.dart';
import 'package:ecommerce/core/local/user_data.dart';

class ChangeProfileRepo {
  Future<Either<String, void>> updateProfileData(
      String userName, String phone) async {
    try {
      FirebaseFirestore.instance
          .collection('users')
          .doc(UserDataService.uid)
          .update(
        {'userName': userName, 'phone': phone},
      );
      LocalStorageService.instance.setUsername(userName);
      UserDataService.username = userName;
      LocalStorageService.instance.setPhone(phone);
      UserDataService.phone = phone;
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }
}
