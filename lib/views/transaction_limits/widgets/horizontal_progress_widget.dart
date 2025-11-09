/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';

class HorizontalProgressWidget extends StatelessWidget {
  final int progress; // Progress value between 0.0 and 1.0
  final double progressBarHeight;
  final Color? progressColor;

  const HorizontalProgressWidget(
      {super.key,
      required this.progress,
      this.progressBarHeight = 20.0,
      this.progressColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: progressBarHeight, // Adjust height as needed
      decoration: BoxDecoration(
        color: Colors.grey[300], // Background color
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: LinearProgressIndicator(
          value: progress / 100, // Set progress value here
          valueColor:
              AlwaysStoppedAnimation<Color>(progressColor ?? Theme.of(context).colorScheme.primary), // Progress color
          backgroundColor: Colors.grey, // Make the background transparent
        ),
      ),
    );
  }
}
