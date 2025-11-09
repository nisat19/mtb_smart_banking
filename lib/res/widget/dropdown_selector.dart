import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class DropdownSelector extends StatelessWidget {
  String labelText;
  ValueChanged<dynamic>? onChanged;
  List<DropdownMenuItem<dynamic>> items;
  String? Function(dynamic)? validator;
  String? dropDownValue;
  final DropdownButtonBuilder? selectedItemBuilder;
  dynamic selectedIndex;
  String? initValue;

  DropdownSelector(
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
    return IntrinsicHeight(
      child: DropdownButtonFormField<dynamic>(
          decoration: const InputDecoration(
              enabledBorder: UnderlineInputBorder(borderSide: BorderSide.none),
              focusedBorder: UnderlineInputBorder(borderSide: BorderSide.none),
              border: InputBorder.none),
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          value: selectedIndex,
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
          focusColor:
              Theme.of(context).extension<CustomThemes>()?.primaryAltarColor ??
                  Theme.of(context).colorScheme.primary,
          elevation: 1,
          selectedItemBuilder: selectedItemBuilder),
    );
  }
}
