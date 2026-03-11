import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workshop_4/views/search_view.dart';
import '../core/blocs/product_bloc/bloc/product_bloc.dart';
import '../core/blocs/product_bloc/bloc/product_event.dart';
import '../core/blocs/product_bloc/bloc/product_state.dart';
import '../core/blocs/favorite_bloc/bloc/favorite_bloc.dart';
import '../core/blocs/favorite_bloc/bloc/favorite_event.dart';
import '../core/blocs/favorite_bloc/bloc/favorite_state.dart';
import '../core/blocs/cart_bloc/bloc/cart_bloc.dart';
import '../core/blocs/cart_bloc/bloc/cart_event.dart';
import '../core/blocs/cart_bloc/bloc/cart_state.dart';
import '../services/product_service.dart';
import '../models/product_model.dart';
import 'details_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(child: Text('Discover')),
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
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: SizedBox(
                  width: 260,
                  height: 50,
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xffF9FAFB),
                      enabled: true,
                      hint: Row(
                        children: [
                          Icon(Icons.search, color: Color(0xff99A1AF)),
                          Text(
                            'Search Performs...',
                            style: TextStyle(color: Color(0xff99A1AF)),
                          ),
                        ],
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff99A1AF)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 50,
                height: 50,
                child: FloatingActionButton(
                  heroTag: 'filter_button',
                  backgroundColor: Color(0xff1A1A1A),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SearchView()),
                    );
                  },
                  child: Icon(Icons.filter_alt_outlined, color: Colors.white),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          Container(
            height: 50,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: 4,

              itemBuilder: (context, index) {
                List<String> type = ["All", "Tshirt", "Jeans", "Shoes"];
                return InkWell(
                  onTap: () {},
                  child: Row(
                    children: [
                      SizedBox(width: 5),
                      Container(
                        width: 90,
                        height: 36,
                        decoration: BoxDecoration(
                          // color: Colors.purpleAccent,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(width: 0.3),
                        ),
                        child: Center(child: Text(type[index])),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ProductLoaded) {
                  final products = state.products;
                  if (products.isEmpty) {
                    return const Center(
                      child: Text(
                        'No products found!',
                        style: TextStyle(fontSize: 20),
                      ),
                    );
                  }
                  return GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 0.6,
                        ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductCard(product: product);
                    },
                  );
                } else if (state is ProductError) {
                  return Center(child: Text(state.message));
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteBloc = context.read<FavoriteBloc>();
    final cartBloc = context.read<CartBloc>();

    return Stack(
      children: [
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailsView(product: product)),
            );
          },
          child: Container(
            width: 160,
            height: 250,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.network(
                    product.thumbnail,
                    width: 140,
                    height: 140,
                    fit: BoxFit.cover,
                  ),
                ),
                Text(product.title),
                Text('\$ ${product.price.toString()}'),
              ],
            ),
          ),
        ),

        Positioned(
          top: 5,
          right: 5,
          child: BlocBuilder<FavoriteBloc, FavoriteState>(
            builder: (context, state) {
              List<Product> favorites = [];
              if (state is FavoriteUpdated) {
                favorites = state.favorites;
              }
              final isFav = favorites.contains(product);
              return IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : Colors.black,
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
        ),

        Positioned(
          bottom: 90,
          right: 10,
          child: BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              List<Product> cartItems = [];
              if (state is CartUpdated) {
                cartItems = state.cartItems;
              }
              final inCart = cartItems.contains(product);
              return IconButton(
                icon: Icon(
                  inCart ? Icons.shopping_cart : Icons.add_shopping_cart,
                  color: Colors.black,
                ),
                onPressed: () {
                  if (!inCart) {
                    context.read<CartBloc>().add(AddToCart(product));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Added to cart')),
                    );
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
