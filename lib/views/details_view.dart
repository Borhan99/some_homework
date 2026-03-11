import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workshop_4/core/blocs/cart_bloc/bloc/cart_bloc.dart';
import '../models/product_model.dart';

import 'package:workshop_4/core/blocs/cart_bloc/bloc/cart_event.dart';
import 'package:workshop_4/core/blocs/favorite_bloc/bloc/favorite_bloc.dart';
import 'package:workshop_4/core/blocs/favorite_bloc/bloc/favorite_event.dart';

class DetailsView extends StatelessWidget {
  final Product product;
  const DetailsView({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteBloc = context.read<FavoriteBloc>();
    final cartBloc = context.read<CartBloc>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(child: Text('Details')),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_none_outlined),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            product.thumbnail,
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              product.title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text('\$ ${product.price.toString()}'),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BlocBuilder<FavoriteBloc, dynamic>(
                  builder: (context, state) {
                    final favorites = state is dynamic
                        ? state.favorites ?? []
                        : [];
                    final isFav = favorites.contains(product);
                    return IconButton(
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : Colors.black,
                        size: 36,
                      ),
                      onPressed: () {
                        if (isFav) {
                          favoriteBloc.add(RemoveFavorite(product));
                        } else {
                          favoriteBloc.add(AddFavorite(product));
                        }
                      },
                    );
                  },
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    cartBloc.add(AddToCart(product));
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Added to cart')));
                  },
                  icon: Icon(Icons.shopping_cart),
                  label: Text('Add to Cart'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
