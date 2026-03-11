import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workshop_4/models/product_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final List<Product> _cartItems = [];

  CartBloc() : super(CartInitial()) {
    on<AddToCart>((event, emit) {
      _cartItems.add(event.product);
      emit(CartUpdated(cartItems: List.from(_cartItems)));
    });

    on<RemoveFromCart>((event, emit) {
      _cartItems.remove(event.product);
      emit(CartUpdated(cartItems: List.from(_cartItems)));
    });
  }
}
