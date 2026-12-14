import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project1/category_container.dart';
import 'package:project1/own_search_bar.dart';

class CategoryPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 50,
                                width: 50,

                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Icon(Icons.arrow_back_ios_new_rounded),
                              ),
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
                          Padding(
                            padding: const EdgeInsets.only(right: 10, left: 10),
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 250, 244, 224),
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Icon(
                                Icons.shopping_bag_outlined,
                                color: const Color.fromARGB(255, 202, 167, 144),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: OwnSearchBar(),
                  ),
                  Row(
                    
                    children: [
                      CategoryContainer(
                        img_source: 'assets/images/category_dogfood.png',
                        category_representation: 'dogfood',
                      ),
                      CategoryContainer(
                        img_source: 'assets/images/category_dogfood.png',
                        category_representation: 'dogfood',
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      CategoryContainer(
                        img_source: 'assets/images/category_dogfood.png',
                        category_representation: 'dogfood',
                      ),
                      CategoryContainer(
                        img_source: 'assets/images/category_dogfood.png',
                        category_representation: 'dogfood',
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      CategoryContainer(
                        img_source: 'assets/images/category_dogfood.png',
                        category_representation: 'dogfood',
                      ),
                      CategoryContainer(
                        img_source: 'assets/images/category_dogfood.png',
                        category_representation: 'dogfood',
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      CategoryContainer(
                        img_source: 'assets/images/category_dogfood.png',
                        category_representation: 'dogfood',
                      ),
                      CategoryContainer(
                        img_source: 'assets/images/category_dogfood.png',
                        category_representation: 'dogfood',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
