import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/wishlist_provider.dart';
import '../providers/cart_provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<WishlistProvider, CartProvider>(
      builder: (context, wishlistProvider, cartProvider, child) {
        return Scaffold(
          appBar: AppBar(title: const Text("My Wishlist")),
          body: wishlistProvider.wishlist.isEmpty
              ? const Center(
                  child: Text("No items in wishlist"),
                )
              : ListView.builder(
                  itemCount:
                      wishlistProvider.wishlist.length,
                  itemBuilder: (context, index) {
                    final product =
                        wishlistProvider.wishlist[index];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: ListTile(
                        leading: Image.network(
                          product.image,
                          width: 60,
                          fit: BoxFit.cover,
                        ),
                        title: Text(product.name),
                        subtitle:
                            Text("₹${product.price}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(
                                  Icons.shopping_cart),
                              onPressed: () {
                                cartProvider
                                    .addToCart(product);
                              },
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                wishlistProvider
                                    .toggleWishlist(product);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
