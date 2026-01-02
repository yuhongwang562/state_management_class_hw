import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management_class_hw/components/menu_item_card.dart';
import 'package:state_management_class_hw/models/order.dart';
import 'package:state_management_class_hw/provider/cart_provider.dart';
import 'package:state_management_class_hw/provider/order_provider.dart';
import 'package:state_management_class_hw/provider/user_provider.dart';
import '../../models/app_user.dart';

class CustomerCartPage extends StatelessWidget {
  const CustomerCartPage({super.key});

  void _todo(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('TODO(HW): $msg')));
  }

  @override
  Widget build(BuildContext context) {
    final AppUser user = context.read<UserProvider>().getUser()!;
    // TODO(HW): 這些都應該來自「購物車狀態」
    final cartItems = context.read<CartProvider>().getCart();
    final totalPrice = context.watch<CartProvider>().getTotalPrice();

    if (cartItems.isEmpty) {
      return const Center(child: Text('Cart is empty (TODO: connect cart state)'));
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: cartItems.length,
            itemBuilder: (_, i) => MenuItemCard(
              item: cartItems[i],
              trailing: FilledButton(
                onPressed: () {
                  // TODO(HW): 加入購物車（Cart state）— Provider/BLoC
                  context.read<CartProvider>().removeItem(i);
                },
                child: const Text('delete'),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total: \$$totalPrice'),
              FilledButton(
                onPressed: () {
                  // TODO(HW): 送出訂單（Order state）並清空購物車
                  List<OrderLine> lines = [];
                  for (var item in cartItems){
                    lines.add(OrderLine(item: item, qty: 1));
                  }

                  Order order = Order(
                    id: Random().nextInt(10000).toString(),
                    customerUsername: user.username,
                    createdAt: DateTime.now(),
                    status: OrderStatus.pending,
                    lines: lines
                  );
                  context.read<CartProvider>().clearCart();
                  context.read<OrderProvider>().addOrder(order);
                  // _todo(context, 'SubmitOrder(customer=${user.username})');
                },
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
