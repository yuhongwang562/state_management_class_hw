import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management_class_hw/provider/order_provider.dart';
import 'package:state_management_class_hw/provider/user_provider.dart';
import '../../models/app_user.dart';
import '../../models/order.dart';
import '../../components/order_card.dart';

class CustomerMyOrdersPage extends StatelessWidget {
  const CustomerMyOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppUser user = context.read<UserProvider>().getUser()!;

    // TODO(HW): 應該從「訂單狀態」拿到 customer 自己的 orders
    final demoOrders = context.read<OrderProvider>().getMyOrders(user.username);

    if (demoOrders.isEmpty) {
      return const Center(child: Text('No orders (TODO: connect order state)'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: demoOrders.length,
      itemBuilder: (_, i) => OrderCard(
        order: demoOrders[i],
        showCustomer: false,
      ),
    );
  }
}
