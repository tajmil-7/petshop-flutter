import 'package:material_ui/material_ui.dart';

class PaymentPage extends StatefulWidget {
  const new({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  @override
  Widget build(BuildContext context) {
return SafeArea(child: Center(child: Text('Payment page')));
  }
}