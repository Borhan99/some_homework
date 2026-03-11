import 'package:equatable/equatable.dart';
import 'package:workshop_4/models/product_model.dart';

abstract class FavoriteState extends Equatable {
  const FavoriteState();

  @override
  List<Object?> get props => [];
}

class FavoriteInitial extends FavoriteState {}

class FavoriteUpdated extends FavoriteState {
  final List<Product> favorites;

  const FavoriteUpdated(this.favorites);

  @override
  List<Object?> get props => [favorites];
}
