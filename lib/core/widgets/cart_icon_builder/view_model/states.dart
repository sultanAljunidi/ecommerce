abstract class CartIconBuilderStates {}

class CartIconBuilderInitial extends CartIconBuilderStates {}

class CartIconBuilderSucess extends CartIconBuilderStates {
  final int count;

  CartIconBuilderSucess({required this.count});
}

class CartIconBuilderError extends CartIconBuilderStates {
  final String error;

  CartIconBuilderError({required this.error});
}

class CartIconBuilderLoading extends CartIconBuilderStates {}
