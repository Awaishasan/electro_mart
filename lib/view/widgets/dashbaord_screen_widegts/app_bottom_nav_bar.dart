import 'package:flutter/material.dart';

import '../../screens/dashboard_screen.dart';

class AppBottomNavBar extends StatefulWidget {

  const AppBottomNavBar({super.key, });

  static const List<_NavItem> _items = [
    _NavItem(icon: Icons.home_rounded, label: 'Home'),
    _NavItem(icon: Icons.inventory_2_rounded, label: 'Products'),
    _NavItem(icon: Icons.receipt_long_rounded, label: 'Orders'),
    _NavItem(icon: Icons.people_alt_rounded, label: 'Customers'),
  ];

  static const List _Build_screens =[
    DashboardScreen(),
    Center(child: Text("Product Screen")),
    Center(child: Text("order Screen")),
    Center(child: Text("customer Screen")),



  ];

  @override
  State<AppBottomNavBar> createState() => _AppBottomNavBarState();
}

class _AppBottomNavBarState extends State<AppBottomNavBar> {
   int currentIndex =0;

   void onItemTapped(value){
     setState(() {
       currentIndex = value;
     });


   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBottomNavBar._Build_screens[currentIndex] ,
     bottomNavigationBar:  BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onItemTapped,
        items: AppBottomNavBar._items.map((item) => BottomNavigationBarItem(
                icon: Icon(item.icon),
                label: item.label,
              ),).toList(),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}
