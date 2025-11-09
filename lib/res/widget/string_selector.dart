import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class StringSelector extends StatelessWidget {
  String? initValue;
  String labelText;
  ValueChanged<String?> onChanged;
  List<DropdownMenuItem<String>> items;
  String? Function(String?)? validator;
  String? dropDownValue;

  StringSelector({
    super.key,
    required this.onChanged,
    required this.items,
    required this.labelText,
    this.initValue,
    this.validator,
    this.dropDownValue,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
          isDense: true,
          labelText: labelText,
          labelStyle: textBody.copyWith(
              color: items.isNotEmpty
                  ? Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                      Theme.of(context).colorScheme.primary
                  : Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          enabledBorder:
              const UnderlineInputBorder(borderSide: BorderSide.none),
          focusedBorder:
              const UnderlineInputBorder(borderSide: BorderSide.none),
          border: InputBorder.none),
      value: null,
      itemHeight: null,
      hint: initValue == null
          ? Text("Select",
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary))
          : Text(" $initValue",
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary)),
      isExpanded: true,
      onChanged: onChanged,
      onSaved: onChanged,
      validator: validator,
      items: items,
      focusColor: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
          Theme.of(context).colorScheme.primary,
      elevation: 1,
    );
  }
}
