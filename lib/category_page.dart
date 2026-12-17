import 'package:material_ui/material_ui.dart';
import 'package:project1/category_container.dart';
import 'package:project1/own_search_bar.dart';

class CategoryPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  List categoryData = [
    {
      'img_source': 'assets/images/category_alerg_sensitive.png',
      'category_representation': 'Alergy & Sensitive',
    },
    {
      'img_source': 'assets/images/category_care.png',
      'category_representation': 'Best Care',
    },
    {
      'img_source': 'assets/images/category_catfood.png',
      'category_representation': 'Cat Food',
    },
    {
      'img_source': 'assets/images/category_dogfood.png',
      'category_representation': 'Dog Food',
    },
    {
      'img_source': 'assets/images/category_feed.png',
      'category_representation': 'Pet Snacks',
    },
    {
      'img_source': 'assets/images/category_safty_care.png',
      'category_representation': 'Safety & Daily Care',
    },
    {
      'img_source': 'assets/images/category_special_offers.png',
      'category_representation': 'Special Offers & Discounts',
    },
    {
      'img_source': 'assets/images/category_vet.png',
      'category_representation': 'Veterinary Care & Health',
    },
  ];
  List get col1categ => categoryData.sublist(0, (categoryData.length ~/ 2));
  List get col2categ =>
      categoryData.sublist((categoryData.length ~/ 2), categoryData.length);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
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
                      Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: categoryData.length ~/ 2,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: CategoryContainer(
                                      img_source:
                                          col1categ[index]['img_source'],
                                      category_representation:
                                          col1categ[index]['category_representation'],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: categoryData.length ~/ 2,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 6,
                                    ),
                                    child: CategoryContainer(
                                      img_source:
                                          col2categ[index]['img_source'],
                                      category_representation:
                                          col2categ[index]['category_representation'],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
