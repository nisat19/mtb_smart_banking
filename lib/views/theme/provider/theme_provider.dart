import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/style/theme_style.dart';

class ThemeProvider with ChangeNotifier {
  ThemeType _themeTypeName = ThemeType.dark;
  // late int position;
  // ThemeProvider({required this.position});
  ThemeProvider();

  ThemeType get themeTypeName => _themeTypeName;
  // ThemeType get themeTypeName => getThemeType(position);

  getTheme(int index) {
    _themeTypeName = getThemeType(index);
    return _themeTypeName;
  }

  setTheme(ThemeType value) {
    _themeTypeName = value;
    notifyListeners();
  }
}

final themeProvider =
    ChangeNotifierProvider<ThemeProvider>((ref) => ThemeProvider());
