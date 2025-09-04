part of '../product_details_view.dart';

class _AddToCartButtonWidgets extends StatelessWidget {
  // ignore: unused_element
  const _AddToCartButtonWidgets();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProductDetailsCubit, ProductDetailsStates>(
      listener: (context, state) => _stateHandler(context, state),
      child: Row(
        children: [
          Flexible(
              child: CustomButton(
                  text: 'Add to Cart',
                  onTap: () {
                    context.read<ProductDetailsCubit>().addToCart(context);
                  })),
        ],
      ),
    );
  }

  void _stateHandler(BuildContext context, ProductDetailsStates state) {
    if (state is AddToCartLoading) {
      CustomDialogLoadingWidget.show(
        context,
      );
    } else if (state is AddToCartSucess) {
      Navigator.pop(context);
      CustomSnakBar.show(context,
          message: 'Product Added To Cart', color: Colors.green);
    } else if (state is AddToCartError) {
      Navigator.pop(context);
      CustomSnakBar.show(context, message: state.error);
    }
  }
}
