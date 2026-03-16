import 'dart:developer' as dev;

import 'package:flutter/material.dart';

class AdaptiveLayoutWidget extends StatelessWidget {
  const AdaptiveLayoutWidget({
    super.key,
    required this.MobileUiScrollUi,
    required this.TabletScroolUi,
    required this.DeskTopUi,
  });
  final WidgetBuilder MobileUiScrollUi, TabletScroolUi, DeskTopUi;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        dev.log(constraints.maxWidth.toString());
        if (constraints.maxWidth < 600) {
          //Mobile Ui
          return MobileUiScrollUi(context);
        } else if (constraints.maxWidth < 900) {
          //Tablet Ui
          return TabletScroolUi(context);
        } else {
          return DeskTopUi(context);
        }
      },
    );
  }
}
