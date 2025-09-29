import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quickserve_hotel/models/cart.dart';

class OrderStatusPage extends StatelessWidget {
  const OrderStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrderState>();
    String label = 'No active order';
    IconData icon = Icons.info_outline;
    Color color = Colors.grey;
    switch (order.stage) {
      case OrderStage.none:
        label = 'No active order';
        icon = Icons.info_outline;
        color = Colors.grey;
        break;
      case OrderStage.preparing:
        label = 'Preparing';
        icon = Icons.kitchen_outlined;
        color = Colors.orange;
        break;
      case OrderStage.onTheWay:
        label = 'On the way';
        icon = Icons.delivery_dining;
        color = Colors.blue;
        break;
      case OrderStage.delivered:
        label = 'Delivered';
        icon = Icons.check_circle_outline;
        color = Colors.green;
        break;
    }

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 64),
          const SizedBox(height: 12),
          Text(label, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          if (order.stage != OrderStage.none)
            ElevatedButton(
              onPressed: order.stage == OrderStage.delivered ? () => order.reset() : null,
              child: const Text('Reset'),
            ),
        ],
      ),
    );
  }
}



