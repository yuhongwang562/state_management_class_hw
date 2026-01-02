import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management_class_hw/provider/user_provider.dart';
import '../../models/app_user.dart';
import '../login_page.dart';
import 'all_orders_page.dart';

class StoreHomePage extends StatelessWidget {
  const StoreHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppUser user = context.read<UserProvider>().getUser()!;
    return Scaffold(
      appBar: AppBar(
        title: Text('Store • ${user.displayName}'),
        actions: [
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
      body: StoreAllOrdersPage(user: user),
    );
  }
}
