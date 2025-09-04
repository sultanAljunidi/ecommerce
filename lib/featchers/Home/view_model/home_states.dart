abstract class HomeStates {}

class HomeInitialStates extends HomeStates {}

class HomeLoadingStates extends HomeStates {}

class HomeSucessStates extends HomeStates {}

class HomeErrorStates extends HomeStates {
  final String error;

  HomeErrorStates({required this.error});
}

class HomeUpadateCategoruIndexStates extends HomeStates {}

class HomeLoadingProductsStates extends HomeStates {}

class HomeErrorProductsStates extends HomeStates {
  final String error;
  HomeErrorProductsStates({required this.error});
}

class HomeUpdateIndexSliderState extends HomeStates {}

class HomeSearchStates extends HomeStates {}
