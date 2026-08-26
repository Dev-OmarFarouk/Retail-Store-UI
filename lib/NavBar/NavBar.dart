import 'package:flutter/material.dart';
import 'package:iti/Screens/CartScreen/CartScreen.dart';
import 'package:iti/Screens/OrdersScreen/OrdersScreen.dart';
import 'package:iti/Screens/ProfileScreen/ProfileScreen.dart';
import 'package:iti/Screens/CategoriesScreen/CategoriesScreen.dart';
import 'package:iti/Screens/Home/Home.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int currentIndex = 0;
  List<Widget> screens = [Home(), CategoriesScreen(), CartScreen(),OrdersScreen(), ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Orders',),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Account',),
        ],
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xffFF5E00),

      ),
    );
  }
}
