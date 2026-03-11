import 'package:equatable/equatable.dart';
import 'package:workshop_4/models/product_model.dart';


abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final List<Product> cartItems;

  const CartUpdated({required this.cartItems});

  @override
  List<Object?> get props => [cartItems];
}
