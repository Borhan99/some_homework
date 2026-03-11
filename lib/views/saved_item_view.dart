import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workshop_4/core/blocs/favorite_bloc/bloc/favorite_bloc.dart';
import 'package:workshop_4/core/blocs/favorite_bloc/bloc/favorite_event.dart';
import 'package:workshop_4/core/blocs/favorite_bloc/bloc/favorite_state.dart';

import '../models/product_model.dart';

class SavedItemView extends StatelessWidget {
  const SavedItemView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Center(
          child: Text(
            'Saved Items',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 26,
              color: Color(0xff1A1A1A),
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_outlined),
          ),
        ],
      ),

      body: BlocBuilder<FavoriteBloc, FavoriteState>(
        builder: (context, state) {
          if (state is FavoriteUpdated) {
            final List<Product> savedItems = state.favorites;

            /// اذا كانت القائمة فارغة
            if (savedItems.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(
                      Icons.favorite_border_outlined,
                      size: 100,
                      color: Color(0xffB3B3B3),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'No Saved Items!',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      width: 250,
                      child: Text(
                        'You don’t have any saved items. Go to home and add some.',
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

            /// عرض المنتجات المحفوظة
            return ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: savedItems.length,
              itemBuilder: (context, index) {
                final product = savedItems[index];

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
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        context.read<FavoriteBloc>().add(
                          RemoveFavorite(product),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Removed from saved')),
                        );
                      },
                    ),
                  ),
                );
              },
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
