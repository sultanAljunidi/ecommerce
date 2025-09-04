abstract class CartStates {}

class CartInitialStates extends CartStates {}

class CartLoadingStates extends CartStates {}

class CartSuccessStates extends CartStates {}

class CartErrorStates extends CartStates {
  final String error;
  CartErrorStates({required this.error});
}

class CartUpdateCountStates extends CartStates {}

class CartUpdateProductsStates extends CartStates {}
