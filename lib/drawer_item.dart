import 'package:flutter/material.dart';

class DrawerItem extends StatelessWidget {
  final IconData icon_from_parent;
  final String text;
  const DrawerItem({
    super.key,
    required this.icon_from_parent,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    List<String> value = text.split("");
    value.map((item) {
      return "$item ";
    });
    String LastText = value.join(" ");
    return ListTile(
      leading: Icon(icon_from_parent, size: 28),
      title: FittedBox(
        child: Text(LastText),
        fit: BoxFit.scaleDown,
        alignment: AlignmentGeometry.centerLeft,
      ),
      style: ListTileStyle.drawer,
    );
  }
}
