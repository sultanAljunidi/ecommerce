import 'package:ecommerce/featchers/favorites/repo/favorite_repo.dart';
import 'package:ecommerce/featchers/favorites/view_model/state.dart';
import 'package:ecommerce/featchers/pruduct_details/model/Product_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesCubit extends Cubit<FavoriteState> {
  FavoritesCubit() : super(FavoritesInitial());
  final _favoriteRepo = FavoriteRepo();
  List<ProductModel> favoriteproducts = [];
  Future<void> getFavorites() async {
    emit(FavoritesLoadingState());
    final result = await _favoriteRepo.getFavorite();
    result.fold((error) => emit(FavoritesErrorState(error: error)), (products) {
      favoriteproducts = products;
      emit(FavoritesSucessState());
    });
  }

  Future<void> removeFromFavorite(String pruductId) async {
    emit(FavoritesUpdateState());
    final result = await _favoriteRepo.removeFromFavorite(pruductId);
    result.fold((error) => emit(FavoritesErrorState(error: error)), (_) {
      favoriteproducts.removeWhere((product) => product.id == pruductId);
      emit(FavoritesSucessState());
    });
  }
}
