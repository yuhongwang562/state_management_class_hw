import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management_class_hw/provider/order_provider.dart';
import '../../models/app_user.dart';
import '../../models/order.dart';
import '../../components/order_card.dart';

class StoreAllOrdersPage extends StatelessWidget {
  final AppUser user;
  const StoreAllOrdersPage({super.key, required this.user});

  void _todo(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('TODO(HW): $msg')));
  }

  @override
  Widget build(BuildContext context) {
    // TODO(HW): 應該從「訂單狀態」拿到 all orders
    final demoOrders = context.watch<OrderProvider>().getAllOrder();

    if (demoOrders.isEmpty) {
      return const Center(child: Text('No orders (TODO: connect order state)'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: demoOrders.length,
      itemBuilder: (_, i) {
        final order = demoOrders[i];
        return OrderCard(
          order: order,
          showCustomer: true,
          trailing: IconButton(
            icon: const Icon(Icons.check_circle_outline, size: 20,),
            onPressed: () {
              // TODO(HW): 更新訂單狀態：pending -> completed（或用 dialog 選擇）
              if(order.status == OrderStatus.pending){
                context.read<OrderProvider>().setStatus(order, OrderStatus.accepted);
                print('set accepted');
              }
              else if(order.status == OrderStatus.accepted){
                context.read<OrderProvider>().setStatus(order, OrderStatus.completed);
                print('set completed');
              }
              _todo(context, 'UpdateStatus(orderId=${order.id}, status=completed)');
            },
          ),
        );
      },
    );
  }
}
