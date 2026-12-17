import 'package:material_ui/material_ui.dart';

class OwnSearchBar extends StatefulWidget {
  const new({super.key});

  @override
  State<OwnSearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<OwnSearchBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
              );
  }
}