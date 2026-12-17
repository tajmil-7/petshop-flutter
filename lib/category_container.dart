import 'package:material_ui/material_ui.dart';

class CategoryContainer extends StatefulWidget {
  final String img_source;
  final String category_representation;
  const new({
    super.key,
    required this.img_source,
    required this.category_representation,
  });

  @override
  State<CategoryContainer> createState() => _CategoryContainerState();
}

class _CategoryContainerState extends State<CategoryContainer> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 240, 238, 233),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: BoxBorder.all(color: Colors.black),
          ),
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.only(top: 5),
                height: 130,
                width: width / 2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Image.asset(widget.img_source),
              ),
              Padding(
                padding: EdgeInsetsGeometry.all(8.0),
                child: Text(widget.category_representation),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
