import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/local/local_storage_service.dart';
import 'package:ecommerce/core/local/user_data.dart';
import 'package:ecommerce/core/theam/app_colors.dart';
import 'package:ecommerce/core/theam/app_padding.dart';
import 'package:ecommerce/core/widgets/cart_icon_builder/view_model/cart_icon_builder_cubit.dart';
import 'package:ecommerce/core/widgets/textField/custom_text_field.dart';
import 'package:ecommerce/featchers/Home/model/categories_model.dart';
import 'package:ecommerce/featchers/Home/view_model/home_cubit.dart';
import 'package:ecommerce/featchers/Home/view_model/home_states.dart';
import 'package:ecommerce/featchers/Login/view/login_view.dart';
import 'package:ecommerce/featchers/favorites/view/favorites_view.dart';
import 'package:ecommerce/featchers/pruduct_details/model/Product_model.dart';
import 'package:ecommerce/featchers/pruduct_details/view/product_details_view.dart';
import 'package:ecommerce/featchers/settings/settings_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
part 'widgets/home_list_product_widgit.dart';
part 'widgets/empty_product_widget.dart';
part 'widgets/home_drawer_widget.dart';
part 'widgets/search_text_field_widgit.dart';
part 'widgets/home_Categories.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => HomeCubit()..getCategories()),
      ],
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Row(
            children: [
              Image.asset(
                'assets/png/imageshome.png',
                height: 50,
              ),
              SizedBox(width: 10),
              Padding(
                padding: AppPadding.allPadding,
                child: Text(
                  'Home',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 0, 97, 176),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.white,
        drawer: _HomeDrawerWidget(),
        body: SafeArea(
          child: Padding(
            padding: AppPadding.allPadding,
            child:
                BlocBuilder<HomeCubit, HomeStates>(builder: (context, state) {
              if (state is HomeLoadingStates) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is HomeErrorStates) {
                return Center(
                  child: Text(state.error),
                );
              } else {
                return RefreshIndicator(
                  backgroundColor: AppColors.black,
                  color: Colors.white,
                  onRefresh: () async {
                    await context.read<HomeCubit>().getCategories();
                    await context.read<CartIconBuilderCubit>().getCount();
                  },
                  child: Column(
                    children: [
                      _SearchTextFieldWidgit(), //text field search
                      SizedBox(height: 20),
                      _HomeCategoriesWidgit(
                          categories: context.read<HomeCubit>().categories),
                      SizedBox(height: 20),
                      state is! HomeLoadingStates &&
                              state is! HomeErrorStates &&
                              state is! HomeLoadingProductsStates &&
                              state is! HomeErrorProductsStates
                          ? context.read<HomeCubit>().products.isEmpty
                              ? _EmptyProductWidget()
                              : _HomeListProductWidgit()
                          : Expanded(
                              child: const Center(
                                child: CircularProgressIndicator(),
                              ),
                            )
                    ],
                  ),
                );
              }
            }),
          ),
        ),
      ),
    );
  }
}
