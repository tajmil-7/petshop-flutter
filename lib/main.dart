import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:project1/bottom_nav.dart';
import 'package:project1/home_screen.dart';
import 'package:project1/productcontainer.dart';
import 'package:project1/my_cart_page.dart';
import 'package:project1/home_screen.dart';
import 'package:project1/category_page.dart';
import 'package:project1/category_container.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    //return MaterialApp(debugShowCheckedModeBanner: false, home: MyCartPage(title_text: 'My Cart demo',));
    // return MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   home: HomeScreen());

    // Category page
    // return MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   home: CategoryPage(),
    // );
    return MaterialApp(debugShowCheckedModeBanner: false,home: BottomNav());
  }
}
