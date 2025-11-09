import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

var minHeight = 15.0;
int gridviewCount = 3;

class FormFieldStyle extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final String hint;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool? obcureText;
  List<TextInputFormatter>? inputFormatters;
  TextInputType? textInputType;
  ValueChanged<String>? onChanged;
  VoidCallback? onTap;
  String? Function(String?)? validator;
  int? maxLines;
  TextInputAction? textInputAction;
  Function(String)? onFieldSubmitted;
  bool? readOnly;
  double? contentPadding;
  bool? hasBottomBorder;
  int? maxLength;
  FormFieldStyle(
      {super.key,
      this.controller,
      required this.label,
      required this.hint,
      this.prefixIcon,
      this.suffixIcon,
      this.obcureText,
      this.inputFormatters,
      this.textInputType,
      this.validator,
      this.onChanged,
      this.onTap,
      this.maxLines,
      this.maxLength,
      this.textInputAction,
      this.onFieldSubmitted,
      this.readOnly,
      this.contentPadding,
      this.hasBottomBorder});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      inputFormatters: inputFormatters,
      autovalidateMode: AutovalidateMode.disabled,
      onChanged: onChanged,
      keyboardType: textInputType,
      textInputAction: textInputAction,
      onTap: onTap,
      obscureText: obcureText ?? false,
      validator: validator,
      maxLines: maxLines == 0 ? null : 1,
      maxLength: maxLength,
      decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              focusColor: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
              hintText: '',
              
              hintStyle: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
              labelStyle: textBody.copyWith(
                color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary,
                fontSize: 14,
              ),
              floatingLabelStyle: textBody.copyWith(
                color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary,
              ),
              floatingLabelBehavior: FloatingLabelBehavior.auto)
          .copyWith(
              contentPadding:
                  EdgeInsets.symmetric(horizontal: contentPadding ?? 16.0),
              labelText: label,
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
              hintText: hint,
              fillColor:
                  Theme.of(context).extension<CustomThemes>()?.textAccent ??
                      Theme.of(context).colorScheme.primary,
              enabledBorder: hasBottomBorder != null && hasBottomBorder!
                  ? const UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey))
                  : InputBorder.none,
              focusedBorder: hasBottomBorder != null && hasBottomBorder!
                  ? UnderlineInputBorder(
                      borderSide: BorderSide(
                          color: Theme.of(context).extension<CustomThemes>()?.primaryAltarColor ??
            Theme.of(context).colorScheme.primary),
                    )
                  : InputBorder.none
                  ),
      onFieldSubmitted: onFieldSubmitted,
      readOnly: readOnly ?? false,
      style: textBody.copyWith(color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
    );
  }
}
