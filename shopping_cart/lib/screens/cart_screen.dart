import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/provider/cart_provider.dart';
import 'package:shopping_cart/widgets/cart_item.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  void checkout(BuildContext context, CartProvider cart) {
    if (cart.items.isEmpty) return;

    final bill = cart.finalPrice;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Order Confirmed!'),
          content: Text(
            'Your order has been placed successfully.\n\n'
            'Total Items: ${cart.totalItems}\n'
            'Original Price: Rs. ${cart.totalPrice.toStringAsFixed(2)}\n'
            'Discount: Rs. ${cart.discount.toStringAsFixed(2)}\n'
            'Final Bill: Rs. ${bill.toStringAsFixed(2)}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                cart.clearCart();
                Navigator.pop(dialogContext);
                Navigator.pop(context);
              },
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return IconButton(
                tooltip: 'Clear Cart',
                icon: const Icon(Icons.delete_sweep),
                onPressed: cart.items.isEmpty
                    ? null
                    : () {
                        cart.clearCart();
                      },
              );
            },
          ),
        ],
      ),

      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 90,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 15),
                  Text('Your cart is empty!', style: TextStyle(fontSize: 20)),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items[index];

                    return CartItemWidget(
                      item: item,

                      onIncrease: () {
                        cart.increaseQuantity(item.product.id);
                      },

                      onDecrease: () {
                        cart.decreaseQuantity(item.product.id);
                      },

                      onRemove: () {
                        cart.removeFromCart(item.product.id);
                      },
                    );
                  },
                ),
              ),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.2),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    billRow('Total Items', '${cart.totalItems}'),

                    billRow(
                      'Original Price',
                      'Rs. ${cart.totalPrice.toStringAsFixed(2)}',
                    ),

                    billRow(
                      'Discount (10%)',
                      '- Rs. ${cart.discount.toStringAsFixed(2)}',
                      color: Colors.green,
                    ),

                    const Divider(),

                    billRow(
                      'Final Price',
                      'Rs. ${cart.finalPrice.toStringAsFixed(2)}',
                      bold: true,
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => checkout(context, cart),
                        child: const Text(
                          'Checkout',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget billRow(
    String title,
    String value, {
    bool bold = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
