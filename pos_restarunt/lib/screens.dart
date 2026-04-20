import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'restaurant_logic.dart';

import 'dart:async';
import 'dart:math' as math;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _login() {
    String username = _usernameController.text;
    String password = _passwordController.text;

    if (username == 'admin' && password == '123') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login Successful'), backgroundColor: Colors.green),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
      );
    } else if (username == 'kitchen' && password == '123') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const KitchenScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid Credentials'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFE3F2FD), Colors.white],
          ),
        ),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.1),
                  blurRadius: 20,
                  spreadRadius: 5,
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.restaurant, size: 64, color: Color(0xFF2196F3)),
                const SizedBox(height: 24),
                Text(
                  'Restaurant POS',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1A237E),
                  ),
                ),
                const SizedBox(height: 8),
                const Text('Login to your account'),
                const SizedBox(height: 32),
                TextField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    labelText: 'Username',
                    prefixIcon: const Icon(Icons.person_outline),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2196F3),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Login'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _logout(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            // Styled Top Section
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Welcome Back,", style: TextStyle(color: Colors.white70, fontSize: 16)),
                          Text("Admin User", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor: Colors.white.withOpacity(0.2),
                        child: IconButton(
                          icon: const Icon(Icons.power_settings_new, color: Colors.white),
                          onPressed: () => _logout(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.calendar_today, color: Colors.white70, size: 18),
                        SizedBox(width: 12),
                        Text("Monday, April 20, 2026", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  )
                ],
              ),
            ),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Services',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        childAspectRatio: 0.85,
                        children: [
                          _OptionCard(
                            title: 'TAKE AWAY',
                            subtitle: 'Instant Pickup',
                            icon: Icons.local_mall_rounded,
                            color: const Color(0xFFFF9800),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const MenuScreen(tableNumber: "Takeaway")),
                              );
                            },
                          ),
                          _OptionCard(
                            title: 'DINE IN',
                            subtitle: 'Table Service',
                            icon: Icons.restaurant_rounded,
                            color: const Color(0xFF2196F3),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const TableSelectionScreen()),
                              );
                            },
                          ),
                          _OptionCard(
                            title: 'KITCHEN',
                            subtitle: 'Live Orders',
                            icon: Icons.kitchen_rounded,
                            color: const Color(0xFF4CAF50),
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const KitchenScreen()));
                            },
                          ),
                          _OptionCard(
                            title: 'REPORTS',
                            subtitle: 'Sales & Data',
                            icon: Icons.analytics_rounded,
                            color: const Color(0xFF9C27B0),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _OptionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 4),
            Text(subtitle, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[600], fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class TableSelectionScreen extends StatelessWidget {
  const TableSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Table", style: TextStyle(fontWeight: FontWeight.bold))),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemCount: 12,
        itemBuilder: (context, index) {
          String tableNum = "T-${index + 1}";
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MenuScreen(tableNumber: "Table ${index + 1}")),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 10)],
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.table_restaurant, size: 24, color: Colors.blue),
                  const SizedBox(height: 4),
                  Text(tableNum, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class MenuScreen extends StatefulWidget {
  final String tableNumber;
  const MenuScreen({super.key, required this.tableNumber});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  bool _showFallingEffect = true;

  @override
  void initState() {
    super.initState();
    // Disable effect after 5 seconds
    Timer(const Duration(seconds: 5), () {
      if (mounted) setState(() => _showFallingEffect = false);
    });
  }
  
  final List<FoodItem> foodItems = [
    FoodItem(id: '1', name: 'Hotdog Burger', price: 7.00, category: 'Burger', imageUrl: 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=400', addons: ['Extra Cheese', 'Jalapenos']),
    FoodItem(id: '2', name: 'Jumbo Prawns Burger', price: 10.00, category: 'Burger', imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400', addons: ['Extra Sauce']),
    FoodItem(id: '3', name: 'Pizza Margherita', price: 12.00, category: 'Pizza', imageUrl: 'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?w=400', addons: ['Olives', 'Mushrooms']),
    FoodItem(id: '4', name: 'Soft Drink', price: 2.50, category: 'Drinks', imageUrl: 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?w=400', addons: ['Ice', 'Lemon']),
  ];

  String selectedCategory = "All Items";

  @override
  Widget build(BuildContext context) {
    var appState = Provider.of<AppState>(context);
    
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text("Order: ${widget.tableNumber}", style: const TextStyle(fontWeight: FontWeight.bold)),
            actions: [
              IconButton(
                onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                ), 
                icon: const Icon(Icons.logout)
              )
            ],
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              bool isWide = constraints.maxWidth > 800;
              return Row(
                children: [
                  // Menu Area
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        // Category Tabs
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Row(
                            children: ["All Items", "Burger", "Pizza", "Drinks"].map((cat) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(cat),
                                  selected: selectedCategory == cat,
                                  onSelected: (val) => setState(() => selectedCategory = cat),
                                  backgroundColor: Colors.white,
                                  selectedColor: Colors.blue[100],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        // Items Grid
                        Expanded(
                          child: GridView.builder(
                            padding: const EdgeInsets.all(16),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: isWide ? 3 : (constraints.maxWidth > 500 ? 2 : 1),
                              childAspectRatio: 0.75,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 16,
                            ),
                            itemCount: foodItems.where((e) => selectedCategory == "All Items" || e.category == selectedCategory).length,
                            itemBuilder: (context, index) {
                              final item = foodItems.where((e) => selectedCategory == "All Items" || e.category == selectedCategory).toList()[index];
                              return _FoodItemTile(item: item);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Cart Area
                  if (isWide || constraints.maxWidth > 600)
                    Container(
                      width: isWide ? 350 : 250,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border(left: BorderSide(color: Colors.grey[200]!)),
                      ),
                      child: _CartSidebar(widget: widget, appState: appState),
                    ),
                ],
              );
            },
          ),
          floatingActionButton: LayoutBuilder(builder: (context, c) {
            if (c.maxWidth <= 600) {
              return FloatingActionButton(
                onPressed: () => _showCartBottomSheet(context, appState),
                child: const Icon(Icons.shopping_cart),
              );
            }
            return const SizedBox.shrink();
          }),
        ),
        if (_showFallingEffect) const FallingFoodAnimation(),
      ],
    );
  }

  void _showCartBottomSheet(BuildContext context, AppState appState) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        child: _CartSidebar(widget: widget, appState: appState),
      ),
    );
  }
}

class _CartSidebar extends StatelessWidget {
  const _CartSidebar({
    super.key,
    required this.widget,
    required this.appState,
  });

  final MenuScreen widget;
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text("Current Order", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: appState.cart.length,
            itemBuilder: (context, index) {
              final cartItem = appState.cart[index];
              return ListTile(
                title: Text(cartItem.item.name),
                subtitle: Text("Qty: ${cartItem.quantity} | ${cartItem.selectedAddons.join(', ')}", style: const TextStyle(fontSize: 12)),
                trailing: Text("₹${cartItem.totalPrice.toStringAsFixed(2)}"),
                onLongPress: () => appState.removeFromCart(index),
              );
            },
          ),
        ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Total:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text("₹${appState.cart.fold(0.0, (sum, item) => sum + item.totalPrice).toStringAsFixed(2)}", 
                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: appState.cart.isEmpty ? null : () {
                        appState.sendToKitchen(
                          widget.tableNumber, 
                          paymentStatus: 'paid',
                        );
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Paid & Sent to Kitchen!")));
                        if (Navigator.canPop(context)) Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text("Pay"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: appState.cart.isEmpty ? null : () {
                        appState.sendToKitchen(
                          widget.tableNumber, 
                          paymentStatus: 'pay_later',
                        );
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Ordered (Pay Later)!")));
                        if (Navigator.canPop(context)) Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: Colors.blue),
                      ),
                      child: const Text("Pay Later"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
}

class _FoodItemTile extends StatelessWidget {
  final FoodItem item;
  const _FoodItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Image.network(item.imageUrl, fit: BoxFit.cover, width: double.infinity),
          ),
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name, 
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        "₹${item.price.toStringAsFixed(2)}", 
                        style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.w500, fontSize: 13),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 36,
                    child: ElevatedButton(
                      onPressed: () => _showAddonDialog(context, item),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text("Add", style: TextStyle(fontSize: 12)),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  void _showAddonDialog(BuildContext context, FoodItem item) {
    showDialog(
      context: context,
      builder: (context) => _AddonDialog(item: item),
    );
  }
}

class _AddonDialog extends StatefulWidget {
  final FoodItem item;
  const _AddonDialog({required this.item});

  @override
  State<_AddonDialog> createState() => _AddonDialogState();
}

class _AddonDialogState extends State<_AddonDialog> {
  int qty = 1;
  List<String> selectedAddons = [];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.item.name),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: () => setState(() => qty > 1 ? qty-- : null), icon: const Icon(Icons.remove_circle_outline)),
              Text("$qty", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              IconButton(onPressed: () => setState(() => qty++), icon: const Icon(Icons.add_circle_outline)),
            ],
          ),
          if (widget.item.addons.isNotEmpty) ...[
            const Divider(),
            const Text("Add-ons", style: TextStyle(fontWeight: FontWeight.bold)),
            ...widget.item.addons.map((addon) {
              return CheckboxListTile(
                title: Text(addon),
                value: selectedAddons.contains(addon),
                onChanged: (val) {
                  setState(() {
                    if (val!) selectedAddons.add(addon);
                    else selectedAddons.remove(addon);
                  });
                },
              );
            }).toList(),
          ]
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text("Cancel")),
        ElevatedButton(
          onPressed: () {
            Provider.of<AppState>(context, listen: false).addToCart(widget.item, qty, selectedAddons);
            Navigator.of(context).pop();
          },
          child: const Text("Add to Cart"),
        ),
      ],
    );
  }
}

class KitchenScreen extends StatelessWidget {
  const KitchenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = Provider.of<AppState>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kitchen Display", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout), 
            onPressed: () => Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const LoginScreen()),
              (route) => false,
            ),
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: appState.kitchenOrders.length,
        itemBuilder: (context, index) {
          final order = appState.kitchenOrders[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Location: ${order.tableNumber}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${order.timestamp.hour}:${order.timestamp.minute.toString().padLeft(2, '0')}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      Text(
                        order.status.toUpperCase(),
                        style: TextStyle(color: order.status == 'prepared' ? Colors.blue : Colors.orange, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const Divider(),
                  ...order.items.map((item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        Text("${item.quantity}x ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                        Expanded(child: Text("${item.item.name} (${item.selectedAddons.join(', ')})")),
                      ],
                    ),
                  )).toList(),
                  if (order.kitchenNote.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.yellow[50], borderRadius: BorderRadius.circular(8)),
                      child: Text("Note: ${order.kitchenNote}", style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 12)),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: order.status == 'prepared' ? null : () => appState.markAsPrepared(order.id),
                          icon: const Icon(Icons.check_circle_outline, size: 18),
                          label: const Text("Make as Prepared"),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filledTonal(
                        onPressed: () => _showNoteDialog(context, appState, order.id, order.kitchenNote),
                        icon: const Icon(Icons.note_add_outlined),
                      ),
                      IconButton.filledTonal(
                        onPressed: () => appState.removeOrder(order.id),
                        icon: const Icon(Icons.delete_outline),
                        color: Colors.red,
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showNoteDialog(BuildContext context, AppState appState, String orderId, String currentNote) {
    final noteController = TextEditingController(text: currentNote);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Kitchen Note"),
        content: TextField(
          controller: noteController,
          decoration: const InputDecoration(hintText: "Enter instructions for chef..."),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              appState.updateKitchenNote(orderId, noteController.text);
              Navigator.pop(context);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }
}

// Falling Animation Widget
class FallingFoodAnimation extends StatefulWidget {
  const FallingFoodAnimation({super.key});

  @override
  State<FallingFoodAnimation> createState() => _FallingFoodAnimationState();
}

class _FallingFoodAnimationState extends State<FallingFoodAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<FallingItem> _items = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 5))..repeat();
    
    // Create random items
    final random = math.Random();
    const icons = [Icons.local_pizza, Icons.lunch_dining, Icons.local_drink, Icons.icecream, Icons.cake];
    
    for (int i = 0; i < 20; i++) {
      _items.add(FallingItem(
        x: random.nextDouble(),
        y: random.nextDouble() * -2.0, // Start above the screen
        speed: 0.005 + random.nextDouble() * 0.015,
        icon: icons[random.nextInt(icons.length)],
        size: 20 + random.nextDouble() * 30,
        rotation: random.nextDouble() * math.pi * 2,
      ));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: FallingPainter(items: _items),
            child: Container(),
          );
        },
      ),
    );
  }
}

class FallingItem {
  double x;
  double y;
  double speed;
  IconData icon;
  double size;
  double rotation;

  FallingItem({required this.x, required this.y, required this.speed, required this.icon, required this.size, required this.rotation});
}

class FallingPainter extends CustomPainter {
  final List<FallingItem> items;
  FallingPainter({required this.items});

  @override
  void paint(Canvas canvas, Size size) {
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    for (var item in items) {
      item.y += item.speed;
      if (item.y > 1.0) item.y = -0.2; // reset to top

      final pos = Offset(item.x * size.width, item.y * size.height);
      
      textPainter.text = TextSpan(
        text: String.fromCharCode(item.icon.codePoint),
        style: TextStyle(
          fontSize: item.size,
          fontFamily: item.icon.fontFamily,
          package: item.icon.fontPackage,
          color: Colors.blue.withOpacity(0.3),
        ),
      );
      
      textPainter.layout();
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(item.rotation);
      textPainter.paint(canvas, Offset(-item.size / 2, -item.size / 2));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
