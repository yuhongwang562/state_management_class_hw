import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management_class_hw/provider/cart_provider.dart';
import 'package:state_management_class_hw/provider/order_provider.dart';
import 'package:state_management_class_hw/provider/user_provider.dart';
import 'views/login_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ordering App',
        theme: ThemeData(useMaterial3: true),
        home: const LoginPage(),
      ),
    );
  }
}
