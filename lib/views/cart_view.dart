import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/blocs/cart_bloc/bloc/cart_bloc.dart';
import '../core/blocs/cart_bloc/bloc/cart_event.dart';
import '../core/blocs/cart_bloc/bloc/cart_state.dart';
import '../models/product_model.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Center(
          child: Text(
            'My Cart',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 26,
              color: Color(0xff1A1A1A),
            ),
          ),
        ),
        actions: const [
          Icon(Icons.notifications_none_outlined),
          SizedBox(width: 10),
        ],
      ),

      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartUpdated) {
            final List<Product> cartItems = state.cartItems;

            /// اذا كانت السلة فارغة
            if (cartItems.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(
                      Icons.shopping_cart,
                      size: 100,
                      color: Color(0xffB3B3B3),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Your Cart is Empty!',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      width: 250,
                      child: Text(
                        'When you add products, they’ll appear here.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xff808080),
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            /// عرض المنتجات داخل السلة
            return ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final product = cartItems[index];

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: ListTile(
                    leading: Image.network(
                      product.thumbnail,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),

                    title: Text(
                      product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    subtitle: Text(
                      '\$ ${product.price}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    trailing: IconButton(
                      icon: const Icon(
                        Icons.remove_shopping_cart,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        context.read<CartBloc>().add(RemoveFromCart(product));

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Removed from cart')),
                        );
                      },
                    ),
                  ),
                );
              },
            );
          }

          return const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart,
                    size: 100,
                    color: Color(0xffB3B3B3),
                  ),
                  Text(
                    'Your Cart is Empty!',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                  ),
                  SizedBox(
                    width: 248,
                    child: Text(
                      'When you add products, they’ll appear here.',
                      style: TextStyle(
                        color: Color(0xff808080),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
