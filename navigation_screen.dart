import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fourth_app/home_screen.dart';
import 'package:fourth_app/profile_screen.dart';
import 'package:fourth_app/cart_screen.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    HomeScreen(),
    const CartScreen(),
    const ProfileScreen(),
  ];
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action for the floating action button
        },
        child: const Icon(Icons.qr_code,color: Color.fromARGB(26, 227, 7, 7),),
        backgroundColor: const Color.fromARGB(255, 242, 241, 241),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items:  [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home,color: Colors.deepOrangeAccent),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.shopping_cart,color: Colors.deepOrangeAccent),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person,color: Colors.deepOrangeAccent),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.bell,color: Colors.deepOrangeAccent),
            label: 'Notifications',
            
          )
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepOrangeAccent,
        unselectedItemColor: Colors.deepOrangeAccent,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

