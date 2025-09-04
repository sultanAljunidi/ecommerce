part of '../favorites_view.dart';

class _FavoriteItemWidget extends StatelessWidget {
  const _FavoriteItemWidget({
    required this.product,
    required this.index,
  });
  final ProductModel product;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Builder(builder: (newcontext) {
        context.read<FavoritesCubit>();
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<FavoritesCubit>(),
                  child: BlocProvider.value(
                    value: context.read<CartIconBuilderCubit>(),
                    child: ProductDetailsView(
                      product: product,
                      fromFavorite: true,
                    ),
                  ),
                ),
              ),
            );
          },
          child: Material(
            color: Colors.white,
            elevation: 8,
            child: Container(
              height: 120,
              child: Row(
                children: [
                  _getImage(product.image),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _getName(product.name),
                        _description(product.description),
                        _getPrice(product.price),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () {
                          context.read<FavoritesCubit>().removeFromFavorite(product.id);
                          context.read<FavoriteIconBuilderCubit>().getCount();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _getImage(String imageUrl) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        height: double.infinity,
        width: 100,
      ),
    );
  }

  Widget _getName(String title) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _getPrice(double price) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Text(
        'price: \$${product.price}',
        style: const TextStyle(
          color: Colors.blue,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _description(String description) {
    return Expanded(
      child: Text(
        description,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
