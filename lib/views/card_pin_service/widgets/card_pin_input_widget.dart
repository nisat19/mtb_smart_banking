/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class CardPINInputWidget extends StatelessWidget {
  TextEditingController controller;
  String hintText;
  String labelText;
  CardPINInputWidget(
      {super.key,
      required this.controller,
      required this.hintText,
      required this.labelText});

  @override
  Widget build(BuildContext context) {
    return TextField(
      showCursor: true,
      textInputAction: TextInputAction.done,
      textAlign: TextAlign.center,
      maxLength: 4,
      autofocus: true,
      keyboardType: TextInputType
          .number, // Platform.isIOS ? const TextInputType.numberWithOptions( signed: true, decimal: true) : TextInputType.number
      cursorColor: Theme.of(context).colorScheme.primary,
      style: textBody.copyWith(
          letterSpacing: 8,
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold),
      autofillHints: const [AutofillHints.oneTimeCode],
      obscureText: true,
      decoration: InputDecoration(
        hintText: hintText,
        // labelText: labelText
      ),
      onChanged: (String value) {},
    );
  }
}
