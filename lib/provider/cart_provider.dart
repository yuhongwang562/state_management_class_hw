import 'package:flutter/cupertino.dart';
import '../models/menu_item.dart';

class CartProvider extends ChangeNotifier {
  final List<MenuItem> _cart = [];

  List<MenuItem> getCart() => _cart;

  int getCartCount(){
    return _cart.length;
  }

  int getTotalPrice(){
    int sum = 0;
    for(var item in _cart){
      sum+=item.price;
    }
    return sum;
  }

  void addItem(MenuItem item){
    _cart.add(item);
    print("add ${item.name}");
    notifyListeners();
  }

  void removeItem(int index){
    _cart.removeAt(index);
    notifyListeners();
  }

  void clearCart(){
    _cart.clear();
    notifyListeners();
  }
}