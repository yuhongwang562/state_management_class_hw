import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management_class_hw/provider/cart_provider.dart';
import '../../provider/user_provider.dart';
import '../../models/app_user.dart';
import '../login_page.dart';
import 'menu_page.dart';
import 'cart_page.dart';
import 'my_orders_page.dart';

class CustomerHomePage extends StatefulWidget {
  const CustomerHomePage({super.key});

  @override
  State<CustomerHomePage> createState() => _CustomerHomePageState();
}

class _CustomerHomePageState extends State<CustomerHomePage> {
  int _idx = 0;

  @override
  Widget build(BuildContext context) {
    final AppUser user = context.read<UserProvider>().getUser()!;
    final pages = [
      CustomerMenuPage(),
      CustomerCartPage(),
      CustomerMyOrdersPage(),
    ];

    // TODO(HW): cart badge 數量應從「購物車狀態」而來
    int cartCount = context.watch<CartProvider>().getCartCount();

    return Scaffold(
      appBar: AppBar(
        title: Text('Customer • ${user.displayName}'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => setState(() => _idx = 1),
              ),
              if (cartCount > 0)
                Positioned(
                  right: 6,
                  top: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(999)),
                    child: Text('$cartCount', style: const TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO(HW): logout 應該清除登入狀態
              context.read<UserProvider>().setUser(null);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
            },
          ),
        ],
      ),
      body: pages[_idx],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _idx,
        onDestinationSelected: (v) => setState(() => _idx = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
          NavigationDestination(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          NavigationDestination(icon: Icon(Icons.receipt_long), label: 'My Orders'),
        ],
      ),
    );
  }
}
