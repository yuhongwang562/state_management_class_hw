import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management_class_hw/provider/cart_provider.dart';
import 'package:state_management_class_hw/provider/user_provider.dart';
import '../../models/app_user.dart';
import '../../services/menu_service.dart';
import '../../components/menu_item_card.dart';

class CustomerMenuPage extends StatelessWidget {
  CustomerMenuPage({super.key});

  final _menuService = MenuService();

  void _todo(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('TODO(HW): $msg')));
  }

  @override
  Widget build(BuildContext context) {
    final AppUser user = context.read<UserProvider>().getUser()!;
    final cartProvider = context.read<CartProvider>();

    return FutureBuilder(
      future: _menuService.getMenu(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final menu = snapshot.data!;

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: menu.length,
          itemBuilder: (context, i) {
            final item = menu[i];
            return MenuItemCard(
              item: item,
              trailing: FilledButton(
                onPressed: () {
                  // TODO(HW): 加入購物車（Cart state）— Provider/BLoC
                  cartProvider.addItem(item);
                  // _todo(context, 'AddToCart(${item.name})');
                },
                child: const Text('Add'),
              ),
            );
          },
        );
      },
    );
  }
}
