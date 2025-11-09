/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';

class DashedBorderTextWidget extends StatelessWidget {
  final String text;
  final Color? textColor;
  final Color? dashColor;
  final double strokeWidth;
  final double gapWidth;
  final TextStyle? textStyle;
  const DashedBorderTextWidget(
      {super.key,
      required this.text,
      this.textColor,
      this.dashColor,
      this.strokeWidth = 1.0,
      this.gapWidth = 5.0,
      this.textStyle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.all(8.0),
      child: CustomPaint(
        painter: DashedBorderPainter(
          context: context,
          dashColor: dashColor ?? Theme.of(context).colorScheme.primary,
          strokeWidth: strokeWidth,
          gapWidth: gapWidth,
        ),
        child: Text(
          text,
          style: textStyle ??
              textBody.copyWith(color: Theme.of(context).colorScheme.primary),
        ),
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  final BuildContext context;
  final Color? dashColor;
  final double strokeWidth;
  final double gapWidth;

  DashedBorderPainter({
    required this.context,
    this.dashColor,
    this.strokeWidth = 1.0,
    this.gapWidth = 5.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = dashColor ?? Theme.of(context).colorScheme.primary
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, size.height / 2);
    path.lineTo(size.width, size.height / 2);

    final dashWidth = strokeWidth * 2;
    final dashSpace = gapWidth;

    for (double distance = 0;
        distance < size.width;
        distance += dashWidth + dashSpace) {
      path.moveTo(distance, size.height / 2);
      path.lineTo(distance + dashWidth, size.height / 2);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
