import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:project1/cat_stack_body.dart';

class HomeStackCat extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeStackCat> createState() => _HomeStackCatState();
}

class _HomeStackCatState extends State<HomeStackCat> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CatStackBody(),
        Positioned(
          bottom: 60,
          left: 47,

          child: ElevatedButton(
            onPressed: () => {},
            child: Text('Shop Now', style: TextStyle(color: Colors.black)),
          ),
        ),
        Positioned(
          right: 22,
          bottom: 27,
          child: Image.asset('assets/images/cat_home.png', height: 250),
        ),
      ],
    );
  }
}
