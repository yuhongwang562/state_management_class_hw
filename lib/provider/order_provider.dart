import 'package:flutter/cupertino.dart';
import '../models/order.dart';

class OrderProvider extends ChangeNotifier {
  final Map<String, List<Order>> _orders = {};

  void addOrder(Order order){
    if(_orders[order.customerUsername] != null){
      _orders[order.customerUsername]!.add(order);
    }
    else{
      List<Order> list = [];
      list.add(order);
      _orders.addAll({order.customerUsername : list});
    }

    notifyListeners();
  }

  List<Order> getMyOrders(String name){
    if(_orders[name] != null){
      return _orders[name]!;
    }
    else{
      return [];
    }
  }

  List<Order> getAllOrder(){
    List<Order> list = [];
    for(var key in _orders.keys){
      for(var order in _orders[key]!){
        list.add(order);
      }
    }
    return list;
  }

  void setStatus(Order order, OrderStatus status){
    final list = _orders[order.customerUsername]!;
    for(int i=0; i<list.length; i++){
      if(order.id == list[i].id){
        list[i] = list[i].copyWith(status: status);
      }
    }
    notifyListeners();
  }
}