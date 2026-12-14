import 'package:flutter/material.dart';
import 'package:project1/category_page.dart';
import 'package:project1/home_screen.dart';
import 'package:project1/my_cart_page.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  List<Widget> pages = [
    HomeScreen(),
    CategoryPage(),
    MyCartPage(title_text: 'cart'),
    Center(child: Text('profile')),
  ];

  List<NavItems> navItems = [
    NavItems(
      title: 'home',
      activeColor: Colors.white,
      icon: Icons.home,
      nonActiveColor: const Color.fromARGB(255, 104, 101, 101),
    ),

    NavItems(
      title: "Categories",
      activeColor: Colors.white,
      icon: Icons.category,
      nonActiveColor: const Color.fromARGB(255, 104, 101, 101),
    ),

    NavItems(
      title: "viewcart",
      activeColor: Colors.white,
      icon: Icons.trolley,
      nonActiveColor: const Color.fromARGB(255, 104, 101, 101),
    ),

    NavItems(
      title: "Profile",
      activeColor: Colors.white,
      icon: Icons.person,
      nonActiveColor: const Color.fromARGB(255, 104, 101, 101),
    ),
  ];

  bool isSelected = false;
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: pages[selectedIndex],
      // bottomNavigationBar: bottom(),
      body: Stack(
        children: [
          pages[selectedIndex],
          Positioned(left: 20, right: 20, bottom: 20, child: bottom()),
        ],
      ),
    );
  }

  Container bottom() {
    return Container(
      width: double.infinity,
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            offset: Offset(3, 3),
            color: Colors.grey.shade400,
            blurRadius: 3,
          ),
          BoxShadow(
            offset: Offset(-3, -3),
            color: Colors.grey.shade400,
            blurRadius: 3,
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(navItems.length, (i) {
          isSelected = selectedIndex == i;
          final items = navItems[i];

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = i;
              });
            },
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: isSelected ? Colors.green : Colors.transparent,
              ),

              child: Row(
                children: [
                  Icon(
                    items.icon,
                    color: isSelected
                        ? items.activeColor
                        : items.nonActiveColor,
                  ),
                  if (isSelected) ...[
                    Text(
                      items.title,
                      style: TextStyle(
                        color: isSelected
                            ? items.activeColor
                            : items.nonActiveColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class NavItems {
  final String title;
  final IconData icon;
  final Color activeColor;
  final Color nonActiveColor;

  const NavItems({
    required this.title,
    required this.activeColor,
    required this.icon,
    required this.nonActiveColor,
  });
}
