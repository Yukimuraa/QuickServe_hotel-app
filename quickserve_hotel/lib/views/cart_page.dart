import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quickserve_hotel/models/cart.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            itemCount: cart.items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = cart.items[index];
              return ListTile(
                leading: CircleAvatar(backgroundImage: NetworkImage(item.item.imageUrl)),
                title: Text(item.item.name),
                subtitle: Text('₹ ${item.item.price.toStringAsFixed(2)}  × ${item.quantity}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(onPressed: () => cart.removeOne(item.item.id), icon: const Icon(Icons.remove_circle_outline)),
                    IconButton(onPressed: () => cart.add(item.item), icon: const Icon(Icons.add_circle_outline)),
                    IconButton(onPressed: () => cart.removeAll(item.item.id), icon: const Icon(Icons.delete_outline)),
                  ],
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(child: Text('Subtotal: ₹ ${cart.subtotal.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
              ElevatedButton.icon(
                onPressed: cart.items.isEmpty ? null : () {
                  context.read<OrderState>().placeOrder();
                  cart.clear();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed!')));
                },
                icon: const Icon(Icons.check_circle),
                label: const Text('Place Order'),
              )
            ],
          ),
        )
      ],
    );
  }
}





