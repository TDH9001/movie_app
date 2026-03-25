import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:movie_app/Tablet_grid_view_builder.dart';
import 'package:movie_app/adaptive_layout_widget.dart';
import 'package:movie_app/custom_drawer.dart';
import 'package:movie_app/Mobile_grid_view_builder.dart';
import 'package:movie_app/desktop_third_screen.dart';
import 'dart:developer' as dev;

import 'package:movie_app/list_view_section.dart';

//TODO: craetea neavigator service
void main() {
  runApp(Course_Assisted_Ui_Testing());
}

class Course_Assisted_Ui_Testing extends StatefulWidget {
  const Course_Assisted_Ui_Testing({super.key});

  @override
  State<Course_Assisted_Ui_Testing> createState() =>
      _Course_Assisted_Ui_TestingState();
}

class _Course_Assisted_Ui_TestingState
    extends State<Course_Assisted_Ui_Testing> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var data = MediaQuery.sizeOf(context);
    //  dev.log("value for the whole screen is ${data.width}");
    dev.log("${data.height.toString()} ${data.width.toString()}");
    return MaterialApp(
      home: Scaffold(
        key: scaffoldKey,
        drawer: const CustomDrawer(),
        appBar:
            MediaQuery.sizeOf(context).width < 900
                ? AppBar(
                  leading: GestureDetector(
                    child: Icon(Icons.menu, color: Colors.white),
                    onTap: () => scaffoldKey.currentState!.openDrawer(),
                  ),
                  title: const Text(
                    'app demo',
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.black,
                )
                : null,
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            _confettiController.play();
          },
          child: const Icon(Icons.celebration),
        ),
        body: Stack(
          children: [
            AdaptiveLayoutWidget(
              MobileUiScrollUi: (context) => MobileUiScrollUi(count: 4, data: data),
              DeskTopUi: (context) => DeskTopUi(),
              TabletScroolUi: (context) => TabletScroolUi(),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirection: math.pi / 2, // radial value - down
                maxBlastForce: 5,
                minBlastForce: 2,
                emissionFrequency: 0.05,
                numberOfParticles: 20,
                gravity: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DeskTopUi extends StatelessWidget {
  const DeskTopUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: CustomDrawer()),
        Expanded(flex: 3, child: TabletScroolUi()),
        Expanded(child: DesktopWidget()),
      ],
    );
  }
}

class TabletScroolUi extends StatelessWidget {
  const TabletScroolUi({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: TabletGridBoxWidget(count: 10)),
        ListViewSection(),
      ],
    );
  }
}

class MobileUiScrollUi extends StatelessWidget {
  const MobileUiScrollUi({super.key, required this.count, required this.data});

  final int count;
  final Size data;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [MobileGridBoxWidget(), ListViewSection()],
    );
  }
}
