import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:ecommerce/featchers/Home/model/categories_model.dart';
import 'package:ecommerce/featchers/pruduct_details/model/Product_model.dart';

class HomeRepo {
  Future<Either<String, List<CategoryModel>>> getCategories() async {
    try {
      //fitch to data
      List<CategoryModel> categories = [];
      final snapshot =
          await FirebaseFirestore.instance.collection('categories').get();
      for (var element in snapshot.docs) {
        categories.add(CategoryModel.formjson(element.data()));
      }
      return Right(categories);
    } on FirebaseException catch (e) {
      return left(e.message ?? '');
    }
  }

  Future<Either<String, List<ProductModel>>> getProductesByCategoryId(
      String categoryId) async {
    try {
      List<ProductModel> prudects = [];
      final snapshot = await FirebaseFirestore.instance
          .collection('categories')
          .doc(categoryId)
          .collection('product')
          .get();

      for (var element in snapshot.docs) {
        prudects.add(ProductModel.fromJson(element.data()));
      }
      return Right(prudects);
    } on FirebaseException catch (e) {
      return Left(e.message ?? '');
    }
  }
}
