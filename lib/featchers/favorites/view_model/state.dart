abstract class FavoriteState {}

class FavoritesInitial extends FavoriteState {}

class FavoritesLoadingState extends FavoriteState {}

class FavoritesSucessState extends FavoriteState {}

class FavoritesErrorState extends FavoriteState {
  final String error;
  FavoritesErrorState({required this.error});
}

class FavoritesUpdateState extends FavoriteState {}
