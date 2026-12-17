import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class PopNavItem {
  final IconData icon;
  final String lable;

  const PopNavItem({required this.icon, required this.lable});
}

class ContainerPopNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<PopNavItem> items;
  final Color? activeColor;
  final Color? inactiveBackgroundColor;
  final Color? barBackgroundColor;

  const ContainerPopNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.activeColor,
    this.inactiveBackgroundColor,
    this.barBackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Text('data'),
    );
  }
}
