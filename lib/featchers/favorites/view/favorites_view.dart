import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/theam/app_colors.dart';
import 'package:ecommerce/core/theam/app_images.dart';
import 'package:ecommerce/core/widgets/cart_icon_builder/view_model/cart_icon_builder_cubit.dart';
import 'package:ecommerce/core/widgets/icon_fovarite/view_model/cubit.dart';
import 'package:ecommerce/featchers/favorites/view_model/cubit.dart';
import 'package:ecommerce/featchers/favorites/view_model/state.dart';
import 'package:ecommerce/featchers/pruduct_details/model/Product_model.dart';
import 'package:ecommerce/featchers/pruduct_details/view/product_details_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
part 'widgets/favorite_item_widget.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => FavoritesCubit()..getFavorites(),
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: Image.asset(
              'assets/png/favorite.gif',
              height: 50,
            ),
            centerTitle: true,
          ),
          backgroundColor: Colors.white,
          body: BlocBuilder<FavoritesCubit, FavoriteState>(
              builder: (context, state) {
            if (state is FavoritesLoadingState) {
              return Center(
                child: CircularProgressIndicator(
                  color: AppColors.black,
                ),
              );
            } else if (state is FavoritesErrorState) {
              return Center(
                child: Text(state.error),
              );
            } else {
              if (context.read<FavoritesCubit>().favoriteproducts.isEmpty) {
                return Center(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Lottie.asset(
                          AppImages.favoriteLogo,
                          height: 200,
                          width: 225,
                          fit: BoxFit.fill,
                        ),
                        SizedBox(height: 20),
                        const Text(
                          'Your favorite list is empty !!',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ]),
                );
              } else {
                return ListView.builder(
                  itemCount:
                      context.read<FavoritesCubit>().favoriteproducts.length,
                  itemBuilder: (context, index) {
                    return _FavoriteItemWidget(
                      product: context
                          .read<FavoritesCubit>()
                          .favoriteproducts[index],
                      index: index,
                    );
                  },
                );
              }
            }
          }),
        ));
  }
}
