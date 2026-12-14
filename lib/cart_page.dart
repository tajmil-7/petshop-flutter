import 'package:flutter/material.dart';
import 'package:project1/cart_container.dart';

class CartPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            CartContainer(),
            CartContainer(),
            CartContainer(),
            CartContainer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 50,
                width: width,
                margin: EdgeInsets.only(top: 20, bottom: 120),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                  border: BoxBorder.all(
                    color: const Color.fromARGB(103, 13, 63, 13),
                    style: BorderStyle.solid,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text('Add More Products', style: TextStyle(color: Color.fromARGB(103, 13, 63, 13), fontWeight: FontWeight.w700),),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
