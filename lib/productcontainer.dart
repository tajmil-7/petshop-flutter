import 'package:material_ui/material_ui.dart';
import 'package:project1/cart_page.dart';

class ProductContainer extends StatefulWidget {
  const new({
    super.key,
    required this.name,
    required this.assetimg,
    required this.Price,
  });
  final String name;
  final String assetimg;
  final String Price;

  @override
  State<ProductContainer> createState() => _ProductContainerState();
}

class _ProductContainerState extends State<ProductContainer> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 350,
        width: width / 2,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color.fromARGB(255, 255, 255, 255),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      height: 200,
                      width: width,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 236, 232, 232),

                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Image.asset(widget.assetimg, height: 100),
                    ),
                  ),
                  Text(widget.name),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star_outline_rounded),
                          Text('4.7'),
                        ],
                      ),

                      Text('(2.2K)'),
                    ],
                  ),
                  SizedBox(height: 15),
                  Text(widget.Price),
                ],
              ),
            ),
            Positioned(
              right: 20,
              top: 20,
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 20,
                child: Icon(
                  Icons.favorite_border_rounded,
                  color: const Color.fromARGB(255, 179, 131, 119),
                ),
              ),
            ),

            Positioned(
              bottom: 8,
              right: 15,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => {},
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 11, 134, 77),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(Icons.add),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
