import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/widgets/loading/custom_loading_widget.dart';
import 'package:ecommerce/core/theam/app_padding.dart';
import 'package:ecommerce/core/widgets/buttoms/custom_button.dart';
import 'package:ecommerce/core/widgets/snakbar/custom_snak_bar.dart';
import 'package:ecommerce/featchers/nav_bar/nav_bar_view.dart';
import 'package:ecommerce/featchers/pruduct_details/model/Product_model.dart';
import 'package:ecommerce/featchers/pruduct_details/view_model/product_details_cubit.dart';
import 'package:ecommerce/featchers/pruduct_details/view_model/product_details_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
part 'widgets/products_details_widgets.dart';
part 'widgets/add_to_cart_Button_widgets.dart';
part 'widgets/fafvorite_icon_widgets.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView(
      {super.key, required this.product, this.fromFavorite = false});
  final ProductModel product;
  final bool fromFavorite;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProductDetailsCubit(pruduct: product, fromFavorite: fromFavorite)
            ..checkIfProductIsExistsInFavorite(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            'Details',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => NavBarView()));
            },
            icon: const Icon(Icons.arrow_back, color: Colors.black),
          ),
          actions: [
            _FafvoriteIconWidget(),
            SizedBox(width: 20),
          ],
        ),
        body: Padding(
          padding: AppPadding.allPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProductsDetailsWidgets(
                product: product,
              ),
              const Spacer(),
              _AddToCartButtonWidgets(),
            ],
          ),
        ),
      ),
    );
  }
}
