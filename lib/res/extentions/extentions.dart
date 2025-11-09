import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:tuple/tuple.dart';

/*
 * Created on Sun Jan 11 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

extension StringToDoubleWithTwoDecimalsExtension on String {
  double toDoubleWithTwoDecimals() {
    double? value;
    try {
      value = double.parse(this);
    } catch (e) {
      value = null;
    }
    return value ?? 0.00; // Default value if parsing fails
  }

  /*Encryption by Md Arifur Rahaman 2nd Nov 2023*/
  Future<String> encrypted() async {
    final String result =
        await AppHelper.platform.invokeMethod('getEncrypted', {'data': this});
    return result;
  }

  /*Decryption by Md Arifur Rahaman on 7th Nov 2023*/
  Future<String> decrypted() async {
    return await AppHelper.platform
        .invokeMethod('getDecrypted', {'data': this});
  }

  /*Replace comma and taka sign from amount string*/
  String replaceCommasBdt() {
    return replaceAll(',', '')
        .replaceAll('৳', '')
        .replaceAll('-', '')
        .replaceAll(' ', '')
        .trim();
  }

  String maskingCard({Tuple2<int, int> variable = const Tuple2(6, 12)}) {
    if (length > 6 && length < 12) {
      return "${substring(0, variable.item1)}******";
    } else if (length > 12) {
      return "${substring(0, variable.item1)}******${substring(variable.item2)}";
    } else {
      return this;
    }
  }

  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}

extension DoubleExtension on double {
  String formatAsFixed(int fractionDigits) {
    return toStringAsFixed(fractionDigits);
  }

  String formatWithCommasAndTwoDecimals() {
    final formatter = NumberFormat("#,##0.00", "en_US");
    return formatter.format(this);
  }

  String formatWithCommas() {
    final formatter = NumberFormat("#,##0", "en_US");
    return formatter.format(this);
  }

  String getCurrencyFormatedText() {
    final formatter = NumberFormat.currency(
      locale: 'hi_IN',
      decimalDigits: 2,
      symbol: '',
    );
    return "৳ ${formatter.format(this)}";
  }
}

extension intExtension on int {
  String formatPadLeft() {
    return toString().padLeft(3, '0');
  }
}

extension HexColor on Color {
  /// String is in the format "aabbcc" or "ffaabbcc" with an optional leading "#".
  static Color fromHex(String hexString) {
    if (hexString.isEmpty) return Colors.white;

    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  /// Prefixes a hash sign if [leadingHashSign] is set to `true` (default is `true`).
  String toHex({bool leadingHashSign = true}) => '${leadingHashSign ? '#' : ''}'
      '${alpha.toRadixString(16).padLeft(2, '0')}'
      '${red.toRadixString(16).padLeft(2, '0')}'
      '${green.toRadixString(16).padLeft(2, '0')}'
      '${blue.toRadixString(16).padLeft(2, '0')}';
}
