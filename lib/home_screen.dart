import 'package:material_ui/material_ui.dart';
import 'package:project1/home_stack_cat.dart';
import 'package:project1/productcontainer.dart';
import 'package:project1/cart_page.dart';

class HomeScreen extends StatefulWidget {
  final String? profileImage;
  final String? userName;

  const HomeScreen({super.key, this.profileImage, this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: Container(
        height: height,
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
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: CircleAvatar(
                              radius: 25,
                              backgroundImage: widget.profileImage != null
                                  ? AssetImage(widget.profileImage!)
                                  : null,
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome Back',
                                style: TextStyle(fontSize: 20),
                              ),
                              Text(
                                widget.userName ?? '',
                                style: TextStyle(
                                  color: const Color.fromARGB(
                                    255,
                                    185,
                                    152,
                                    130,
                                  ),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 250, 244, 224),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Icon(
                            Icons.favorite_outline_rounded,
                            color: const Color.fromARGB(255, 202, 167, 144),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Padding(
                            padding: const EdgeInsets.only(right: 10, left: 10),
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 250, 244, 224),
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: const Icon(
                                Icons.shopping_bag_outlined,
                                color: Color.fromARGB(255, 202, 167, 144),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 20),
                HomeStackCat(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Categories',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextButton(onPressed: () => {}, child: Text('See All')),
                    ],
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  backgroundImage: AssetImage(
                                    'assets/images/c_f.png',
                                  ),
                                  radius: 20,
                                  child: null,
                                ),
                                Text(
                                  'Dry Cat Food',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: AssetImage(
                                  'assets/images/d_f.png',
                                ),
                                radius: 20,
                                child: null,
                              ),
                              Text(
                                'Dry Dog Food',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: AssetImage(
                                  'assets/images/m_t.png',
                                ),
                                radius: 20,
                                child: null,
                              ),
                              Text(
                                'Meat Treat',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: AssetImage(
                                  'assets/images/c_t.png',
                                ),
                                radius: 20,
                                child: null,
                              ),
                              Text(
                                'Fish Treat',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: AssetImage(
                                  'assets/images/p_t.png',
                                ),
                                radius: 20,
                                child: null,
                              ),
                              Text(
                                'Prawn Treat',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: AssetImage(
                                  'assets/images/Med.png',
                                ),
                                radius: 20,
                                child: null,
                              ),
                              Text(
                                'Med',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Popular Products',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextButton(onPressed: () => {}, child: Text('See All')),
                    ],
                  ),
                ),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: productData.length,
                        itemBuilder: (context, index) {
                          return ProductContainer(
                            name: productData[index]['name'],
                            assetimg: productData[index]['assetimg'],
                            Price: productData[index]['Price'],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
