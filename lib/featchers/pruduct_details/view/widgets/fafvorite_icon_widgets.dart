part of '../product_details_view.dart';

class _FafvoriteIconWidget extends StatelessWidget {
  // ignore: unused_element
  const _FafvoriteIconWidget();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailsCubit, ProductDetailsStates>(
        buildWhen: (_, current) =>
            current is GetFavoriteLoading ||
            current is GetFavoriteSucess ||
            current is GetFavoriteError,
        builder: (context, state) {
          if (state is GetFavoriteLoading) {
            return SizedBox(
                height: 20, width: 20, child: CircularProgressIndicator());
          }
          return context.read<ProductDetailsCubit>().isFavorite
              ? GestureDetector(
                  onTap: () {
                    context
                        .read<ProductDetailsCubit>()
                        .removeFromFavorite(context);
                  },
                  child: const Icon(Icons.favorite, color: Colors.red))
              : GestureDetector(
                  onTap: () {
                    context.read<ProductDetailsCubit>().addToFavorite(context);
                  },
                  child:
                      const Icon(Icons.favorite_border, color: Colors.black));
        });
  }
}
