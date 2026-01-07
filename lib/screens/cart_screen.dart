import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController discountController =
      TextEditingController();
  double discountPercent = 0;

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        final double discountAmount =
            cartProvider.totalPrice * (discountPercent / 100);
        final double finalTotal =
            cartProvider.totalPrice - discountAmount;

        return Scaffold(
          appBar: AppBar(
            title: const Text("My Cart"),
          ),
          body: cartProvider.cartItems.isEmpty
              ? const Center(
                  child: Text("Your cart is empty"),
                )
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: cartProvider.cartItems.length,
                        itemBuilder: (context, index) {
                          final product =
                              cartProvider.cartItems[index];

                          return Card(
                            margin:
                                const EdgeInsets.all(10),
                            child: ListTile(
                              leading: Image.network(
                                product.image,
                                width: 60,
                                fit: BoxFit.cover,
                              ),
                              title: Text(product.name),
                              subtitle:
                                  Text("₹${product.price}"),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  cartProvider
                                      .removeFromCart(
                                          product);
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    
                    Padding(
                      padding:
                          const EdgeInsets.all(10),
                      child: TextField(
                        controller:
                            discountController,
                        keyboardType:
                            TextInputType.number,
                        decoration:
                            const InputDecoration(
                          labelText: "Discount %",
                          border:
                              OutlineInputBorder(),
                        ),
                        onChanged: (value) {
                          setState(() {
                            discountPercent =
                                double.tryParse(
                                        value) ??
                                    0;
                          });
                        },
                      ),
                    ),

                    
                    Padding(
                      padding:
                          const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                        children: [
                          Text(
                              "Subtotal: ₹${cartProvider.totalPrice}"),
                          Text(
                              "Discount: ₹${discountAmount.toStringAsFixed(2)}"),
                          const Divider(),
                          Text(
                            "Total: ₹${finalTotal.toStringAsFixed(2)}",
                            style:
                                const TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                   
                    Padding(
                      padding:
                          const EdgeInsets.all(10),
                      child: SizedBox(
                        width:
                            double.infinity,
                        child:
                            ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context:
                                  context,
                              builder:
                                  (_) =>
                                      AlertDialog(
                                title: const Text(
                                    "Order Confirmed"),
                                content:
                                    const Text(
                                  "Your order has been placed successfully!",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed:
                                        () {
                                      Navigator.pop(
                                          context);
                                    },
                                    child:
                                        const Text(
                                            "OK"),
                                  )
                                ],
                              ),
                            );
                          },
                          child: const Text(
                              "Confirm Order"),
                        ),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
