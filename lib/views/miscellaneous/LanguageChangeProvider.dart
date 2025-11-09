// ignore_for_file: file_names

import 'package:flutter/cupertino.dart';

class LanguageChangeProvider {
  Locale? _currentLocale;

  Locale? get currentLocale => _currentLocale;

  void changeLocale(String locale) {
    _currentLocale = Locale(locale);
  }
}
