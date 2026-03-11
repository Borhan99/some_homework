import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workshop_4/models/product_model.dart';
import 'package:workshop_4/services/product_service.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductService service;

  ProductBloc({required this.service}) : super(ProductInitial()) {
    on<LoadProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        final ProductModel? result = await service.getAll();
        if (result != null) {
          emit(ProductLoaded(result.products));
        } else {
          emit(ProductError('Failed to load products'));
        }
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });

    on<SearchProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        final ProductModel? result = await service.searchProducts(event.query);
        if (result != null) {
          emit(ProductLoaded(result.products));
        } else {
          emit(ProductError('No products found for "${event.query}"'));
        }
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });
  }
}
