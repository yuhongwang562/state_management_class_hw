import 'package:flutter/material.dart';
import '../models/order.dart';
import 'status_chip.dart';

class OrderCard extends StatelessWidget {
  final Order order;
  final bool showCustomer;
  final Widget? trailing;

  const OrderCard({
    super.key,
    required this.order,
    required this.showCustomer,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final linesText = order.lines
        .map((l) => '${l.item.name} x${l.qty} = \$${l.lineTotal}')
        .join('\n');

    return Card(
      child: Column(
        children: [
          ListTile(
            title: Text('Order #${order.id}  •  \$${order.total}'),
            subtitle: Text(
              '${showCustomer ? "Customer: ${order.customerUsername}\n" : ""}'
                  'Time: ${order.createdAt}\n'
                  '$linesText',
            ),
            isThreeLine: true,
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                StatusChip(status: order.status),
                // if (trailing != null) const SizedBox(height: 5),

              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
