import 'package:flutter/material.dart';

class PaymentPage extends StatefulWidget {
  const new({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  @override
  Widget build(BuildContext context) {
return SafeArea(child: Center(child: Container(child: Text('Payment page'),)));
  }
}