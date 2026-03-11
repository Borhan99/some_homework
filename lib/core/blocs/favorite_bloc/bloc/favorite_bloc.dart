import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workshop_4/models/product_model.dart';
import 'favorite_event.dart';
import 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final List<Product> _favorites = [];

  FavoriteBloc() : super(FavoriteInitial()) {

    on<AddFavorite>((event, emit) {

      final exists =
          _favorites.any((product) => product.id == event.product.id);

      if (!exists) {
        _favorites.add(event.product);
      }

      emit(FavoriteUpdated(List.from(_favorites)));
    });

    on<RemoveFavorite>((event, emit) {

      _favorites.removeWhere(
        (product) => product.id == event.product.id,
      );

      emit(FavoriteUpdated(List.from(_favorites)));
    });

  }
}