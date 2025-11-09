/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class PasswordChangeTextFieldWidget extends ConsumerStatefulWidget {
  PasswordChangeTextFieldWidget(
      {super.key,
      required this.label,
      required this.hint,
      required this.controller,
      required this.validationMsg,
      required this.keyboardType,
      this.maxLength,
      required this.secureText,
      required this.fieldType,
      required this.validator});
  String label;
  String hint;
  TextEditingController controller;
  String validationMsg;
  TextInputType keyboardType;
  int? maxLength;
  bool secureText;
  FieldType fieldType;
  String? Function(String?)? validator;

  @override
  ConsumerState<PasswordChangeTextFieldWidget> createState() =>
      _PasswordChangeTextFieldWidgetState();
}

class _PasswordChangeTextFieldWidgetState
    extends ConsumerState<PasswordChangeTextFieldWidget> {
  final isSecureText = StateProvider((ref) => false);

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      updateSecureTextState();
    });
  }

  @override
  Widget build(BuildContext context) {
    final secureState = ref.watch(isSecureText);
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      inputFormatters: widget.maxLength != null
          ? [LengthLimitingTextInputFormatter(widget.maxLength)]
          : null,
      
      decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
              focusColor: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
              hintText: '',
              hintStyle: textBody.copyWith(
               color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
              ),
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
              labelText: widget.label,
              contentPadding: EdgeInsets.zero,
              suffixIcon: widget.secureText
                  ? SizedBox(
                      height: 32,
                      width: 32,
                      child: IconButton(
                        onPressed: () {
                          ref.read(isSecureText.notifier).state = !secureState;
                        },
                        icon: Icon(
                          // Based on passwordVisible state choose the icon
                          secureState ? Icons.visibility : Icons.visibility_off,
                          color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    )
                  : null,
              hintText: widget.hint),
      style: textBody.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
      validator: widget.validator,
      obscureText: secureState,
    );
  }

  void updateSecureTextState() {
    ref.read(isSecureText.notifier).state = widget.secureText;
  }
}

enum FieldType { userId, accCardNo, password }
