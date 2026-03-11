import 'package:equatable/equatable.dart';
import 'package:workshop_4/models/product_model.dart';

abstract class FavoriteEvent extends Equatable {
  const FavoriteEvent();

  @override
  List<Object?> get props => [];
}

class AddFavorite extends FavoriteEvent {
  final Product product;

  const AddFavorite(this.product);

  @override
  List<Object?> get props => [product];
}

class RemoveFavorite extends FavoriteEvent {
  final Product product;

  const RemoveFavorite(this.product);

  @override
  List<Object?> get props => [product];
}