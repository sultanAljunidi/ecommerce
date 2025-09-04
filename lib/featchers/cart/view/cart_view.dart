import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/theam/app_images.dart';
import 'package:ecommerce/core/theam/app_padding.dart';
import 'package:ecommerce/core/widgets/buttoms/custom_button.dart';
import 'package:ecommerce/featchers/cart/view_model/cubit.dart';
import 'package:ecommerce/featchers/cart/view_model/states.dart';
import 'package:ecommerce/featchers/pruduct_details/model/Product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
part 'widgets/cart_Items_widget.dart';
part 'widgets/counter_widget.dart';
part 'widgets/checkout_button_widget.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartCubit()..getCartItems(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
            backgroundColor: Colors.white,
            centerTitle: true,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/png/logocart.jpg',
                  height: 60,
                ),
                const Text(
                  'Cart',
                  style: TextStyle(
                      color: Color.fromARGB(255, 0, 97, 176), fontWeight: FontWeight.bold),
                ),
              ],
            )),
        body: SafeArea(
          child: BlocBuilder<CartCubit, CartStates>(buildWhen: (_, current) {
            return current is! CartUpdateCountStates;
          }, builder: (context, state) {
            if (state is CartLoadingStates) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (state is CartErrorStates) {
              return Center(
                child: Text(state.error),
              );
            } else {
              if (context.read<CartCubit>().products.isEmpty) {
                return Center(
                  child: Padding(
                    padding: AppPadding.allPadding,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Lottie.asset(
                          AppImages.cartEmptyLogo,
                          height: 300,
                          width: 225,
                          fit: BoxFit.fill,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Your Cart is Empty !!',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                return Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                          itemCount: context.read<CartCubit>().products.length,
                          itemBuilder: (context, index) {
                            return _CartItemsWidget(
                              product: context.read<CartCubit>().products[index],
                              index: index,
                            );
                          }),
                    ),
                    _ChekOutButtonWidget(),
                    SizedBox(height: 20),
                  ],
                );
              }
            }
          }),
        ),
      ),
    );
  }
}
