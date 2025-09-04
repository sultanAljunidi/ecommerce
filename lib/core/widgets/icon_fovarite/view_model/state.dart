abstract class FavoriteIconBuilderStates {}

class FavoriteIconBuilderInitial extends FavoriteIconBuilderStates {}

class FavoriteIconBuilderSucess extends FavoriteIconBuilderStates {
  final int count;

  FavoriteIconBuilderSucess({required this.count});
}

class FavoriteIconBuilderError extends FavoriteIconBuilderStates {
  final String error;

  FavoriteIconBuilderError({required this.error});
}

class FavoriteIconBuilderLoading extends FavoriteIconBuilderStates {}
