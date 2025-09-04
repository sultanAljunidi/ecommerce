import 'package:ecommerce/core/widgets/cart_icon_builder/view_model/cart_icon_builder_cubit.dart';
import 'package:ecommerce/core/widgets/icon_fovarite/view_model/cubit.dart';
import 'package:ecommerce/core/widgets/icon_fovarite/view_model/state.dart';
import 'package:ecommerce/featchers/favorites/view/favorites_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteIconBuilder extends StatelessWidget {
  const FavoriteIconBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlocBuilder<FavoriteIconBuilderCubit, FavoriteIconBuilderStates>(
          builder: (context, state) {
            if (state is FavoriteIconBuilderLoading) {
              return Padding(
                padding: const EdgeInsets.all(4),
                child: SizedBox(
                  height: 10,
                  width: 10,
                  child: CircularProgressIndicator(
                    color: Colors.black,
                  ),
                ),
              );
            } else if (state is FavoriteIconBuilderSucess) {
              return Stack(
                children: [
                  Builder(builder: (newContext) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: newContext.read<FavoriteIconBuilderCubit>(),
                              child: BlocProvider.value(
                                  value: newContext.read<CartIconBuilderCubit>(),
                                  child: const FavoritesView()),
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(100)),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Stack(
                            children: [
                              Icon(
                                Icons.favorite_border_outlined,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  Container(
                    height: 20,
                    width: 18,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        state.count.toString(),
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            } else if (state is FavoriteIconBuilderError) {
              return GestureDetector(
                  onTap: () => context.read<FavoriteIconBuilderCubit>().getCount(),
                  child: Icon(Icons.replay));
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }
}
