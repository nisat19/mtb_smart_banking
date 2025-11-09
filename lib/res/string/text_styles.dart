// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

const text12Gray = TextStyle(
  fontSize: 12,
  color: AppColor.gray,
);
const text14GrayBold = TextStyle(
  fontSize: 14,
  color: AppColor.gray,
  fontWeight: FontWeight.bold,
);
const text12GrayBold = TextStyle(
  fontSize: 12,
  color: AppColor.gray,
  fontWeight: FontWeight.bold,
);

const textTitle =
    TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold);

const textSubTitle = TextStyle(fontSize: 9, color: Colors.black);

const textLarge = TextStyle(fontSize: 22, fontWeight: FontWeight.bold);

const textSemiLarge = TextStyle(fontSize: 22, color: Colors.black);

const textMedium =
    TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.w500);

const textSemiMediumBold =
    TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.w600);

var textSmall = const TextStyle(fontSize: 14, fontWeight: FontWeight.normal);

const textSmallBold = TextStyle(fontSize: 14, fontWeight: FontWeight.bold);

const textBody = TextStyle(fontSize: 16);

const textBodyBold = TextStyle(fontSize: 14, fontWeight: FontWeight.bold);

const textFaded = TextStyle(fontSize: 12, color: Colors.grey);

const appBarTitle = TextStyle(
  fontSize: 18,
  color: Colors.white,
);

const appBarSubTitle = TextStyle(
  fontSize: 10,
  color: Colors.white,
);

const textTitleGray16 =
    TextStyle(fontSize: 16, color: AppColor.gray, fontWeight: FontWeight.w500);
const textTitleGray16Bold =
    TextStyle(fontSize: 16, color: AppColor.gray, fontWeight: FontWeight.bold);
const textTitleGray14 =
    TextStyle(fontSize: 14, color: AppColor.gray, fontWeight: FontWeight.w500);
const textTitleGray12 =
    TextStyle(fontSize: 12, color: AppColor.gray, fontWeight: FontWeight.w500);
const textTitleGray14Bold =
    TextStyle(fontSize: 14, color: AppColor.gray, fontWeight: FontWeight.bold);
const textTitleGray12Bold =
    TextStyle(fontSize: 12, color: AppColor.gray, fontWeight: FontWeight.bold);
const textTitleGray20Bold =
    TextStyle(fontSize: 20, color: AppColor.gray, fontWeight: FontWeight.bold);

const textTitlePrimary14 = TextStyle(fontSize: 14, fontWeight: FontWeight.w500);
const textOrange12Bold = TextStyle(fontSize: 12, fontWeight: FontWeight.bold);

const widgetVerticaGap = 10.0;
const textfieldgap = 23.0;
const textLineGap = 5.0;
const textIconSize = 15.0;

ThemeData dateTimeTheme = ThemeData(
  primarySwatch: Colors.grey,
  splashColor: Colors.black,
  textTheme: const TextTheme(
      // subtitle1: TextStyle(color: Colors.black),
      // button: TextStyle(color: Colors.black),
      ),
  colorScheme: const ColorScheme.light(
    primaryContainer: Colors.black,
    secondaryContainer: Colors.black,
    onSecondary: Colors.black,
    onPrimary: Colors.white,
    surface: Colors.black,
    onSurface: Colors.black,
    secondary: Colors.black,
  ),
  dialogBackgroundColor: Colors.white,
);
InputDecoration dateTimeDecoration(String lableText, BuildContext context) {
  return InputDecoration(
      suffixIcon: Icon(
        Icons.calendar_month,
        color: Theme.of(context).colorScheme.primary,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: BorderSide(
          color:
              Theme.of(context).extension<CustomThemes>()?.primaryAltarColor ??
                  Theme.of(context).colorScheme.primary,
        ),
      ),
      labelStyle: TextStyle(
          fontFamily: GoogleFonts.roboto().fontFamily,
          color: Theme.of(context).colorScheme.primary),
      contentPadding: const EdgeInsets.only(left: 21, top: 10, bottom: 10),
      focusColor: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
      //icon of text field
      labelText: lableText //label text of field
      );
}

class CustomStyle {
  late BuildContext context;

  CustomStyle.of(BuildContext _context) {
    context = _context;
  }

  BoxDecoration getCBoxdecortion() {
    return BoxDecoration(
      color: Theme.of(context).extension<CustomThemes>()?.cardBoxPrimary,
      border: Border.all(
          width: 1,
          color: Theme.of(context).extension<CustomThemes>()?.cardBoxBorder ??
              HexColor.fromHex('#EAE7EA')),
      borderRadius: const BorderRadius.all(Radius.circular(4)),
    );
  }
}

final singleBoxDecoration = BoxDecoration(
    border: Border.all(color: HexColor.fromHex('#EAE7EA')),
    borderRadius: const BorderRadius.all(Radius.circular(10)));
