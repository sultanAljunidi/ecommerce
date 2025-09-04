import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce/core/local/user_data.dart';
import 'package:ecommerce/featchers/pruduct_details/model/Product_model.dart';

class ProductDetailsRepo {
  Future<Either<String, bool>> addToCart({
    required ProductModel pruductDetails,
  }) async {
    try {
      final result = await _checkIfProductExistsInCart(pruductDetails.id);
      result.fold(
          (_) async => await _addNewProductToCart(pruductDetails),
          (productFromCart) async =>
              await _updateProductCount(productFromCart));
      return const Right(true);
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }

  Future<void> _addNewProductToCart(ProductModel pruduct) async {
    pruduct.count = 1;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(UserDataService.uid)
        .collection('cart')
        .doc(pruduct.id)
        .set(pruduct.toJson());
    log('add New Product DATA${pruduct.toJson()}');
  }

  Future<void> _updateProductCount(ProductModel pruduct) async {
    pruduct.count = (pruduct.count ?? 0) + 1;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(UserDataService.uid)
        .collection('cart')
        .doc(pruduct.id)
        .update(pruduct.toJson());
    log('Update  Product DATA${pruduct.toJson()}');
  }

  Future<Either<void, ProductModel>> _checkIfProductExistsInCart(
      String id) async {
    final result = await FirebaseFirestore.instance
        .collection('users')
        .doc(UserDataService.uid)
        .collection('cart')
        .doc(id)
        .get();
    if (result.exists) {
      ProductModel product = ProductModel.fromJson(result.data() ?? {});
      return Right(product);
    } else {
      return const Left(null);
    }
  }

  Future addToFavorite(ProductModel pruduct) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(UserDataService.uid)
          .collection('favorite')
          .doc(pruduct.id)
          .set(pruduct.toJson());
      return const Right(true);
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }

  Future<Either<String, void>> removeFromFavorite(String pruductId) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(UserDataService.uid)
          .collection('favorite')
          .doc(pruductId)
          .delete();
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }

  Future<Either<String, bool>> checkIfProductIsExistsInFavorite(
      String pruductId) async {
    try {
      final result = await FirebaseFirestore.instance
          .collection('users')
          .doc(UserDataService.uid)
          .collection('favorite')
          .doc(pruductId)
          .get();
      if (result.exists) {
        return const Right(true);
      } else {
        return const Right(false);
      }
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }
}
