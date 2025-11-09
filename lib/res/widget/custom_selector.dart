import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class CustomSelector extends StatelessWidget {
  String labelText;
  ValueChanged<int?>? onChanged;
  List<DropdownMenuItem<int>> items;
  String? Function(int?)? validator;
  String? dropDownValue;
  final DropdownButtonBuilder? selectedItemBuilder;
  int selectedIndex;
  String? initValue;

  CustomSelector(
      {super.key,
      required this.onChanged,
      required this.items,
      required this.labelText,
      this.validator,
      this.dropDownValue,
      this.selectedItemBuilder,
      required this.selectedIndex,
      this.initValue});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
        decoration: InputDecoration(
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
        value: selectedIndex < items.length
            ? items.elementAt(selectedIndex).value
            : items.first.value,
        hint: initValue == null
            ? Text("Select",
                style: textBody.copyWith(
                    color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary))
            : Text(" $initValue",
                style: textBody.copyWith(
                    color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary)),
        isExpanded: true,
        onChanged: onChanged,
        onSaved: onChanged,
        validator: validator,
        items: items,
        focusColor:
            Theme.of(context).extension<CustomThemes>()?.primaryAltarColor ?? Theme.of(context).colorScheme.primary,
        elevation: 1,
        selectedItemBuilder: selectedItemBuilder);
  }
}
