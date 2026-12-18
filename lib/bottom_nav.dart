import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:project1/category_page.dart';
import 'package:project1/home_screen.dart';
import 'package:project1/my_cart_page.dart';
import 'package:project1/profile_page.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key, this.name, this.assetimg, this.Price});
  final String? name;
  final String? assetimg;
  final String? Price;
  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      HomeScreen(
        profileImage: 'assets/images/profile.jpeg',
        userName: 'Tajmil J',
      ),
      CategoryPage(),
      MyCartPage(
        title_text: 'cart',
        name: widget.name,
        assetimg: widget.assetimg,
        Price: widget.Price,
      ),
      ProfilePage(),
    ];
  }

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
      icon: Symbols.ad_group ,
      nonActiveColor: const Color.fromARGB(255, 104, 101, 101),
    ),

    NavItems(
      title: "Cart",
      activeColor: Colors.white,
      icon: Icons.shopping_cart_rounded,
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
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      // body: pages[selectedIndex],
      // bottomNavigationBar: bottom(),
      body: Stack(
        children: [
          pages[selectedIndex],
          Positioned(left: 20, right: 20, bottom: 20, child: bottom(width)),
        ],
      ),
    );
  }

  Container bottom(double width) {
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
        mainAxisAlignment: .center,
        mainAxisSize: .max,
        children: List.generate(navItems.length, (i) {
          isSelected = selectedIndex == i;
          final items = navItems[i];

          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                setState(() {
                  selectedIndex = i;
                });
              },
              child: Container(
                height: 60,
                width: width / 4.5,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: .circular(25),
                  color: isSelected ? Colors.green : Colors.transparent,
                ),

                child: Row(
                  mainAxisAlignment: .spaceEvenly,
                  children: [
                    Icon(
                      items.icon,
                      color: isSelected
                          ? items.activeColor
                          : items.nonActiveColor,
                    ),
                    if (isSelected) ...[
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            items.title,
                            style: TextStyle(
                              color: isSelected
                                  ? items.activeColor
                                  : items.nonActiveColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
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
