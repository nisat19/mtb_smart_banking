import 'package:flutter/services.dart';

class DecimalInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // Allow empty text or valid decimal format (with up to 2 decimal places)
    if (text.isEmpty || RegExp(r'^\d+\.?\d{0,2}$').hasMatch(text)) {
      return newValue;
    }
    
    // If invalid, return the old value
    return oldValue;
  }
}
