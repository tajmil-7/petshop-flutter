import 'package:material_ui/material_ui.dart';

class DeliveryPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 8,
                right: 8,
                top: 8,
                bottom: 17,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Delivery Address',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: const Color.fromARGB(255, 11, 134, 77),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Add New'),
                          Padding(
                            padding: const EdgeInsets.all(3),
                            child: Container(
                              height: 20,
                              width: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: const Color.fromARGB(255, 11, 134, 77),
                                ),
                              ),
                              child: Icon(
                                Icons.add,
                                size: 15,
                                color: const Color.fromARGB(255, 11, 134, 77),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: height / 6.5,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: .circular(20),
                  color: Colors.white,
                  border: .all(color: const Color.fromARGB(255, 11, 134, 77)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.home,
                        color: const Color.fromARGB(255, 11, 134, 77),
                        size: 33,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Home',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text('12, 4th Cross St, Ramapuram,'),
                            Text('Chennai-600053'),
                          ],
                        ),
                      ),
                      Spacer(),
                      Icon(
                        Icons.edit_outlined,
                        color: const Color.fromARGB(255, 11, 134, 77),
                        size: 33,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: height / 6.5,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: .circular(20),
                  color: Colors.white,
                  border: .all(color: const Color.fromARGB(255, 11, 134, 77)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.apartment,
                        color: const Color.fromARGB(255, 11, 134, 77),
                        size: 33,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hostel',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text('Room 123, AMS Mens Hostel'),
                            Text('Chennai-600055'),
                          ],
                        ),
                      ),
                      Spacer(),
                      Icon(
                        Icons.edit_outlined,
                        color: const Color.fromARGB(255, 11, 134, 77),
                        size: 33,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                'Delivery Speed',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: height / 9,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: .circular(20),
                  color: Colors.white,
                  border: .all(color: const Color.fromARGB(255, 11, 134, 77)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.radio_button_checked,
                        color: const Color.fromARGB(255, 11, 134, 77),
                        size: 33,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Standart Delivery',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text('Free, EST: 2-3 days'),
                          ],
                        ),
                      ),
                      Spacer(),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: height / 9,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: .circular(20),
                  color: Colors.white,
                  border: BoxBorder.all(
                    color: const Color.fromARGB(255, 143, 146, 145),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.radio_button_off_outlined,
                        color: const Color.fromARGB(255, 139, 143, 141),
                        size: 33,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Express Delivery',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text('\$5.99, Tomorrow Evening'),
                          ],
                        ),
                      ),
                      Spacer(),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                'Delivery Speed',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: height / 9,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: .circular(20),
                  color: Colors.white,
                  border: .all(color: const Color.fromARGB(255, 11, 134, 77)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.notes_rounded,
                        color: const Color.fromARGB(255, 170, 173, 172),
                        size: 33,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Add instructions for delivery driver',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 192, 191, 191),
                              ),
                            ),
                            Text(
                              '(e.g., Leave on gate, call upon arrival...)',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 192, 191, 191),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 60,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: .circular(30),
                  color: const Color.fromARGB(255, 11, 134, 77),
                ),
                child: Row(
                  children: [
                    Spacer(),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Continue To Payment',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.arrow_right_alt_outlined,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),

                    Spacer(),
                  ],
                ),
              ),
            ),
            SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
