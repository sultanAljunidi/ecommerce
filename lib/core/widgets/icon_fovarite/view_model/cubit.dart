import 'package:ecommerce/core/widgets/icon_fovarite/view_model/state.dart';
import 'package:ecommerce/featchers/favorites/repo/favorite_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteIconBuilderCubit extends Cubit<FavoriteIconBuilderStates> {
  FavoriteIconBuilderCubit() : super(FavoriteIconBuilderInitial());
  int count = 0;
  final _favoritRepo = FavoriteRepo();
  Future<void> getCount() async {
    emit(FavoriteIconBuilderLoading());
    final result = await _favoritRepo.getCount();
    result.fold((erorr) => emit(FavoriteIconBuilderError(error: erorr)),
        (count) {
      this.count = count;
      emit(FavoriteIconBuilderSucess(count: count));
    });
  }
}
