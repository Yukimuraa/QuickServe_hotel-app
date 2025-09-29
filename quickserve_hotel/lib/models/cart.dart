import 'package:flutter/foundation.dart';
import 'package:quickserve_hotel/models/menu_item.dart';

class CartItem {
  final MenuItemModel item;
  int quantity;

  CartItem({required this.item, this.quantity = 1});

  double get total => item.price * quantity;
}

class CartModel extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList(growable: false);

  double get subtotal => _items.values.fold(0, (sum, e) => sum + e.total);

  void add(MenuItemModel item) {
    final existing = _items[item.id];
    if (existing != null) {
      existing.quantity += 1;
    } else {
      _items[item.id] = CartItem(item: item);
    }
    notifyListeners();
  }

  void removeOne(String itemId) {
    final existing = _items[itemId];
    if (existing == null) return;
    existing.quantity -= 1;
    if (existing.quantity <= 0) {
      _items.remove(itemId);
    }
    notifyListeners();
  }

  void removeAll(String itemId) {
    _items.remove(itemId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

enum OrderStage { none, preparing, onTheWay, delivered }

class OrderState extends ChangeNotifier {
  OrderStage stage = OrderStage.none;

  void placeOrder() {
    stage = OrderStage.preparing;
    notifyListeners();
    Future.delayed(const Duration(seconds: 2), () {
      stage = OrderStage.onTheWay;
      notifyListeners();
      Future.delayed(const Duration(seconds: 2), () {
        stage = OrderStage.delivered;
        notifyListeners();
      });
    });
  }

  void reset() {
    stage = OrderStage.none;
    notifyListeners();
  }
}





