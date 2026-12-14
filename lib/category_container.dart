import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class CategoryContainer extends StatefulWidget {
  final String img_source;
  final String category_representation;
  new({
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
        color: Colors.amberAccent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(top: 5),
            height: 130,
            width: width / 2,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
            child: Image.asset(widget.img_source),
          ),
          Padding(
            padding: EdgeInsetsGeometry.all(8.0),
            child: Text(widget.category_representation),
          ),
        ],
      ),
    );
  }
}
