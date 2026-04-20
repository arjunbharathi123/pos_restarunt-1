import 'package:flutter/foundation.dart';

class FoodItem {
  final String id;
  final String name;
  final double price;
  final String category;
  final String imageUrl;
  final List<String> addons;

  FoodItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.imageUrl,
    this.addons = const [],
  });
}

class CartItem {
  final FoodItem item;
  int quantity;
  List<String> selectedAddons;

  CartItem({
    required this.item,
    this.quantity = 1,
    this.selectedAddons = const [],
  });

  double get totalPrice => (item.price + (selectedAddons.length * 3.0)) * quantity;
}

class RestaurantOrder {
  final String id;
  final List<CartItem> items;
  final String tableNumber;
  final DateTime timestamp;
  String status; // 'pending', 'prepared'
  String kitchenNote;
  String paymentStatus; // 'unpaid', 'paid', 'pay_later'

  RestaurantOrder({
    required this.id,
    required this.items,
    required this.tableNumber,
    required this.timestamp,
    this.status = 'pending',
    this.kitchenNote = '',
    this.paymentStatus = 'unpaid',
  });
}

class AppState extends ChangeNotifier {
  List<CartItem> _cart = [];
  List<RestaurantOrder> _kitchenOrders = [];

  List<CartItem> get cart => _cart;
  List<RestaurantOrder> get kitchenOrders => _kitchenOrders;

  void addToCart(FoodItem item, int quantity, List<String> addons) {
    _cart.add(CartItem(item: item, quantity: quantity, selectedAddons: List.from(addons)));
    notifyListeners();
  }

  void removeFromCart(int index) {
    _cart.removeAt(index);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  void sendToKitchen(String tableNumber, {required String paymentStatus, String note = ''}) {
    if (_cart.isEmpty) return;
    
    _kitchenOrders.add(RestaurantOrder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: List.from(_cart),
      tableNumber: tableNumber,
      timestamp: DateTime.now(),
      paymentStatus: paymentStatus,
      kitchenNote: note,
    ));
    
    _cart.clear();
    notifyListeners();
  }

  void markAsPrepared(String orderId) {
    int index = _kitchenOrders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _kitchenOrders[index].status = 'prepared';
      notifyListeners();
    }
  }

  void updateKitchenNote(String orderId, String note) {
    int index = _kitchenOrders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _kitchenOrders[index].kitchenNote = note;
      notifyListeners();
    }
  }

  void removeOrder(String orderId) {
    _kitchenOrders.removeWhere((o) => o.id == orderId);
    notifyListeners();
  }
}
