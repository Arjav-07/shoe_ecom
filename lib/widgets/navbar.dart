import 'package:demoo/pages/home_page.dart';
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
    const Scaffold(),
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      bottomNavigationBar: BottomNavigationBar(
        // --- Here is the property in use ---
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
          BottomNavigationBarItem(icon: Icon(Iconsax.notification),label: 'Notification',),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline),label: 'Profile',),
        ],
        currentIndex: 0,
        onTap: (index) {
          setState(() {
            selectedIndex = index; // Use setState and the 'index' parameter
            });
          },
      ),
      body: pages[selectedIndex],
    );
  }
}