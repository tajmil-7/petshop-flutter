import 'package:material_ui/material_ui.dart';

class CatStackBody extends StatefulWidget {
  const new({super.key});

  @override
  State<CatStackBody> createState() => _SearchbarState();
}

class _SearchbarState extends State<CatStackBody> {
  @override
  Widget build(BuildContext context) {
    return Container(
          width: double.infinity,
          height: 336,
          color: Colors.transparent,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 50,
                margin: EdgeInsets.symmetric(horizontal: 10),
                padding: EdgeInsets.only(left: 20, right: 10),

                decoration: BoxDecoration(
                  color: const Color.fromRGBO(250, 244, 224, 1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.search,
                          color: const Color.fromARGB(255, 202, 167, 144),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'Search',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 202, 167, 144),
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 238, 232, 209),
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Icon(
                            Icons.tune_rounded,
                            color: const Color.fromARGB(255, 202, 167, 144),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              Container(
                height: 196,
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 10),
                padding: EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 11, 134, 77),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 10,
                      child: Text(
                        'Limitted Offer',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Positioned(
                      top: 47,
                      child: Text(
                        '30% Off',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                    Positioned(
                      top: 90,
                      child: Text(
                        'Premium Nutrition for your Pet',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
  }
}