import 'package:ecommerce/featchers/Home/model/categories_model.dart';
import 'package:ecommerce/featchers/pruduct_details/model/Product_model.dart';
import 'package:ecommerce/featchers/Home/repo/home_repo.dart';
import 'package:ecommerce/featchers/Home/view_model/home_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialStates());
  final searchController = TextEditingController();
  final homeRepo = HomeRepo();
  List<CategoryModel> categories = [];
  List<ProductModel> products = [];
  List<ProductModel> searchproducts = [];
  int selectedIndex = 0;
  // CategoryModel? selectedCategory;//selectedCategory?.id ?? ''

  Future<void> getCategories() async {
    emit(HomeLoadingStates());
    final result = await homeRepo.getCategories();
    result.fold(
      (error) => emit(HomeErrorStates(error: error)),
      (categories) {
        this.categories = categories;
        getPruductsByCategoryId();
      },
    );
  }

  void changeSelectedIndex(int index) {
    selectedIndex = index;
    emit(HomeUpadateCategoruIndexStates());
    getPruductsByCategoryId();
  }

  Future<void> getPruductsByCategoryId() async {
    emit(HomeLoadingProductsStates());
    final result = await homeRepo.getProductesByCategoryId(categories[selectedIndex].id);
    result.fold((error) => emit(HomeErrorStates(error: error)), (products) {
      this.products = products;
      searchProductsByName(searchController.text);
      emit(HomeSucessStates());
    });
  }

  void searchProductsByName(String name) async {
    searchproducts.clear();
    for (var element in products) {
      if (element.name.toLowerCase().contains(name)) {
        searchproducts.add(element);
      }
    }
    emit(HomeSearchStates());
  }
}
