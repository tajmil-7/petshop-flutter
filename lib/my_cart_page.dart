import 'package:material_ui/material_ui.dart';
import 'package:project1/cart_page.dart';
import 'package:project1/delivery_page.dart';
import 'package:project1/payment_page.dart';

class MyCartPage extends StatefulWidget {
  const MyCartPage({super.key,
  required this.title_text, 
  this.name,
    this.assetimg,
   this.Price,});
  final String title_text;
  final String ?name;
  final String ?assetimg;
  final String ?Price;
  @override
  State<MyCartPage> createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3,
        child: Container(
          decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    const Color.fromARGB(255, 253, 255, 136),
                    const Color.fromARGB(255, 255, 255, 255),
                  ],
                ),
              ),
          child: Scaffold(backgroundColor: Colors.transparent,
            
            appBar: AppBar(backgroundColor: Colors.transparent,
            leading: Icon(Icons.arrow_back_rounded),
            centerTitle: true,
            title:    Text(
                      widget.title_text,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        
                      ),
                    ),
                    bottom: TabBar(
                      dividerColor: Colors.transparent,
                      indicatorColor:Colors.green ,
                      tabs: [
                  Tab(text: 'Cart',),
                  Tab(text: 'Deliver',),
                  Tab(text: 'Payment',),
                ]
                ),),
            body:TabBarView(
              physics: NeverScrollableScrollPhysics(),
              children: 
            [
              CartPage(name: '',assetimg: '',Price: '',),
              DeliveryPage(),
              PaymentPage()
            ])
                    ),
      ),
      ),
    );
  }
}


