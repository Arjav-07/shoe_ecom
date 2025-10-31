import 'package:demoo/pages/home_page.dart';
import 'package:demoo/pages/order_page.dart';
import 'package:demoo/pages/setting_page.dart';
import 'package:demoo/pages/search_page.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key, required this.title});
  final String title;

  @override
  State<Navbar> createState() => _Navbar();
}

class _Navbar extends State<Navbar> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const HomePage(),
    const SearchPage(),
    const OrderPage(),
    const SettingsPage(),
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: Colors.black38,
        selectedItemColor: Colors.black,

        type: BottomNavigationBarType.fixed,
        
        showSelectedLabels: true,
        showUnselectedLabels: false,

        elevation: 0,
        backgroundColor: Colors.white,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Iconsax.home),label: 'Home',),
          BottomNavigationBarItem(icon: Icon(Icons.search),label: 'Search',),
          // Changed icon to better represent Orders/Shipping
          BottomNavigationBarItem(icon: Icon(Iconsax.box),label: 'Orders',), 
          BottomNavigationBarItem(icon: Icon(Icons.person_outline),label: 'Profile',),
        ],
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
            });
          },
      ),
      body: pages[selectedIndex],
    );
  }
}