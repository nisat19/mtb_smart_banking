import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

// ignore: must_be_immutable
class BackgroundGenerator extends StatelessWidget {
  BuildContext context;
  Widget child;
  AdjustColor? color;
  BackgroundGenerator(
      {super.key, required this.context, required this.child, this.color});

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      SvgPicture.asset(
        'assets/svg/shape.svg',
        alignment: Alignment.topCenter,
      ),
      child
    ]);
  }
}

class AdjustColor {
  Color topColor;
  Color bottomColor;
  AdjustColor({required this.topColor, required this.bottomColor});
}
