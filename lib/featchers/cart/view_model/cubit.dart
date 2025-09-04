import 'package:ecommerce/core/widgets/cart_icon_builder/view_model/cart_icon_builder_cubit.dart';
import 'package:ecommerce/featchers/cart/repo/cart_repo.dart';
import 'package:ecommerce/featchers/cart/view_model/states.dart';
import 'package:ecommerce/featchers/pruduct_details/model/Product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartStates> {
  CartCubit() : super(CartInitialStates());
  final _cartRepo = CartRepo();
  List<ProductModel> products = [];
  double totalPrice = 0.0;

  Future<void> getCartItems() async {
    emit(CartLoadingStates());
    final result = await _cartRepo.getCartItems();
    result.fold((erorr) => emit(CartErrorStates(error: erorr)), (products) {
      this.products = products;
      calculateTotal();
      emit(CartSuccessStates());
    });
  }

  Future<void> updateCount(int index) async {
    final count = products[index].count;
    final productId = products[index].id;

    _cartRepo.updateCount(count!, productId);
  }

  addCount(int index) async {
    products[index].count = (products[index].count ?? 1) + 1;
    calculateTotal();
    updateCount(index);
    emit(CartUpdateCountStates());
  }

  removeCount(int index) {
    if ((products[index].count ?? 0) <= 1) return;
    products[index].count = (products[index].count ?? 1) - 1;
    calculateTotal();
    updateCount(index);
    emit(CartUpdateCountStates());
  }

  void removeProduct(String productId, BuildContext context) async {
    final iconCartCubit = context.read<CartIconBuilderCubit>();
    products.removeWhere((product) => product.id == productId);
    calculateTotal();
    emit(CartUpdateProductsStates());
    final result = await _cartRepo.removeProduct(productId);
    result.fold((erorr) => emit(CartErrorStates(error: erorr)), (_) {
      iconCartCubit.getCount();
    });
  }

  void calculateTotal() {
    totalPrice = 0.0;
    for (var element in products) {
      final totalCountPrice = element.price * (element.count ?? 1);
      totalPrice = totalPrice + totalCountPrice;
      String formatedTotalPrice = (totalPrice.toStringAsFixed(2));
      totalPrice = double.parse(formatedTotalPrice);
    }
  }
}
