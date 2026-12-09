import 'package:flutter/material.dart';

class DeliveryPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Center(child: Container(child: Text(' Delivery page'),)));
  }
}