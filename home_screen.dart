import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:fourth_app/cart_screen.dart';
import 'package:fourth_app/profile_screen.dart';


class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
  Widget _buildChip(String label, bool isSelected) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: Colors.pink[100],
      backgroundColor: Colors.grey[200],
      labelStyle: TextStyle(
        color: isSelected ? Colors.pink : Colors.black,
        fontWeight: FontWeight.bold,
      ),
      onSelected: (_) {},
    );
  }
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    Center(),
    CartScreen(),
    ProfileScreen()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink[50],
        elevation: 0,
        title: TextField(
          decoration: InputDecoration(
            hintText: "Find Your Product",
            hintStyle: TextStyle(color: const Color.fromARGB(255, 236, 61, 61)),
            prefixIcon: Icon(Icons.search, color: const Color.fromARGB(255, 236, 61, 61)),
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(vertical: 0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),)),

actions: [
        IconButton(
          icon: Icon(Icons.notifications, color: const Color.fromARGB(255, 235, 24, 24)),
          onPressed: () {
            // Handle notification button press
          },
        ),
      ],),
body: SingleChildScrollView(
padding:EdgeInsets.all(16),
child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[

ClipRRect(borderRadius:BorderRadius.circular(16) ,child:Image.asset("")),

SizedBox(height: 16),

Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
 ListBody(
          children: [
            HomeScreen()._buildChip("All", true),
            HomeScreen()._buildChip("Category", false),
            HomeScreen()._buildChip("Top", false),
            HomeScreen()._buildChip("Recommended", false),
          ],
        )
      ]
    )]
    )

    











),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepOrangeAccent,
        unselectedItemColor: Colors.deepOrangeAccent,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home, color: Colors.deepOrangeAccent),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.shopping_cart, color: Colors.deepOrangeAccent),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person, color: Colors.deepOrangeAccent),
            label: 'Profile',
          ),
        ],
      ),
      
  );
  }

    
  
}
