/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

// ignore: must_be_immutable
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

Widget noDataFoundWidget(BuildContext context, String errorMessage) {
  return Center(
      child: SingleChildScrollView(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset("assets/png/item_not_available.png",
            height: 120, width: 120),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            errorMessage,
            textAlign: TextAlign.center,
            style: textMedium.copyWith(
              color: 
              Theme.of(context).extension<CustomThemes>()?.textPrimary ?? Theme.of(context).colorScheme.primary),
          ),
        )
      ],
    ),
  ));
}
