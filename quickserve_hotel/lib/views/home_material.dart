import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:quickserve_hotel/models/menu_item.dart';
import 'package:quickserve_hotel/services/menu_service.dart';
import 'package:quickserve_hotel/views/cart_page.dart';
import 'package:quickserve_hotel/views/menu_page.dart';
import 'package:quickserve_hotel/views/order_status_page.dart';
import 'package:quickserve_hotel/views/orders_page.dart';
import 'package:quickserve_hotel/widgets/primary_button.dart';

class HomeMaterialScreen extends StatefulWidget {
  const HomeMaterialScreen({super.key});

  @override
  State<HomeMaterialScreen> createState() => _HomeMaterialScreenState();
}

class _HomeMaterialScreenState extends State<HomeMaterialScreen> {
  late Future<List<MenuItemModel>> _futureMenu;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _futureMenu = MenuService.fetchMenuItems();
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const MenuPage(),
      const CartPage(),
      const OrderStatusPage(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('QuickServe - Material')),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Menu')),
            const ListTile(title: Text('Home')),
            const ListTile(title: Text('Orders')),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.view_quilt_outlined),
              title: const Text('Layout Demos'),
              subtitle: const Text('Open sample layouts 1-10'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/demos');
              },
            ),
          ],
        ),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.local_shipping), label: 'Status'),
        ],
      ),
    );
  }
}


