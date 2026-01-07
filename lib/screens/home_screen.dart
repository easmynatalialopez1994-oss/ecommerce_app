import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/wishlist_provider.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

static final List<Product> products = [
  Product(
    id: '1',
    name: 'Nike Shoes',
    image:
        'https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg?auto=compress&cs=tinysrgb&w=600',
    price: 2500,
    description:
        'Nike running shoes designed for maximum comfort and durability.',
  ),
  Product(
    id: '2',
    name: 'Headphones',
    image:
        'https://images.pexels.com/photos/3394650/pexels-photo-3394650.jpeg?auto=compress&cs=tinysrgb&w=600',
    price: 1800,
    description:
        'Premium over-ear headphones with deep bass and clear sound.',
  ),
  Product(
    id: '3',
    name: 'Smart Watch',
    image:
        'https://images.pexels.com/photos/267394/pexels-photo-267394.jpeg?auto=compress&cs=tinysrgb&w=600',
    price: 3200,
    description:
        'Advanced smartwatch with health tracking features.',
  ),
  Product(
    id: '4',
    name: 'Laptop',
    image:
        'https://images.pexels.com/photos/18105/pexels-photo.jpg?auto=compress&cs=tinysrgb&w=600',
    price: 65000,
    description:
        'High performance laptop for work and entertainment.',
  ),
  Product(
    id: '5',
    name: 'Bluetooth Speaker',
    image:
        'https://images.pexels.com/photos/63703/pexels-photo-63703.jpeg?auto=compress&cs=tinysrgb&w=600',
    price: 4200,
    description:
        'Portable Bluetooth speaker with powerful sound.',
  ),
  Product(
    id: '6',
    name: 'DSLR Camera',
    image:
        'https://images.pexels.com/photos/51383/photo-camera-subject-photographer-51383.jpeg?auto=compress&cs=tinysrgb&w=600',
    price: 48000,
    description:
        'Professional DSLR camera for high-quality photography.',
  ),
  Product(
    id: '7',
    name: 'Gaming Mouse',
    image:
        'https://images.pexels.com/photos/2115257/pexels-photo-2115257.jpeg?auto=compress&cs=tinysrgb&w=600',
    price: 1500,
    description:
        'High precision gaming mouse with ergonomic design.',
  ),
  Product(
    id: '8',
    name: 'Keyboard',
    image:
        'https://images.pexels.com/photos/841228/pexels-photo-841228.jpeg?auto=compress&cs=tinysrgb&w=600',
    price: 2200,
    description:
        'Mechanical keyboard ideal for gaming and typing.',
  ),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopX'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Consumer<WishlistProvider>(
          builder: (context, wishlistProvider, child) {
            return GridView.builder(
              itemCount: products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return ProductCard(
                  product: product,
                  isFavorite:
                      wishlistProvider.wishlist.contains(product),
                  onFavoriteToggle: () {
                    wishlistProvider.toggleWishlist(product);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
