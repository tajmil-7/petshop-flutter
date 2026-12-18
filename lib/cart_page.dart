import 'package:material_ui/material_ui.dart';
import 'package:project1/cart_container.dart';

class CartPage extends StatefulWidget {
  
const CartPage({
    super.key,
    required this.name,
    required this.assetimg,
    required this.Price,
  });
  final String name;
  final String assetimg;
  final String Price;
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List productData = [
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_1.png',
      'Price': '\$ 3.99',
    },
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_2.png',
      'Price': '\$ 3.99',
    },
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_3.png',
      'Price': '\$ 3.99',
    },
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_4.png',
      'Price': '\$ 3.99',
    },
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_5.png',
      'Price': '\$ 3.99',
    },
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_6.png',
      'Price': '\$ 3.99',
    },
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_7.png',
      'Price': '\$ 3.99',
    },
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_8.png',
      'Price': '\$ 3.99',
    },
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_9.png',
      'Price': '\$ 3.99',
    },
    {
      'name': 'Cat Food',
      'assetimg': 'assets/images/con_10.png',
      'Price': '\$ 3.99',
    },
  ];
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            CartContainer(name: widget.name,assetimg: "assets/images/con_10.png",Price: widget.Price,),
                      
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
                  child: Text(
                    'Add More Products',
                    style: TextStyle(
                      color: Color.fromARGB(103, 13, 63, 13),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
