/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class UpdateNidInfoWidget extends ConsumerStatefulWidget {
  OnNIDFormSubmitCallback callback;
  String nid;
  String dob;

  UpdateNidInfoWidget(
      {required this.callback,
      required this.nid,
      required this.dob,
      super.key});

  @override
  ConsumerState<UpdateNidInfoWidget> createState() =>
      _UpdateNidInfoWidgetState();
}

class _UpdateNidInfoWidgetState extends ConsumerState<UpdateNidInfoWidget> {
  late OverlayEntry loader;
  final nidController = TextEditingController();
  final dobController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loader = AppHelper.overlayLoaderCircularIndicator(context);
    nidController.text = widget.nid;
    dobController.text = widget.dob;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Wrap(
            children: [
              Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white, // Container background color
                  borderRadius:
                      BorderRadius.circular(8.0), // Set the corner radius
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(S.of(context).update_nid_info, style: textLarge),
                    SizedBox(
                      height: minHeight * 2,
                    ),
                    FormFieldStyle(
                      controller: nidController,
                      label: S.of(context).nid_card,
                      textInputType: TextInputType.number,
                      hasBottomBorder: true,
                      contentPadding: 0,
                      hint: "",
                      validator: (input) => input!.isEmpty
                          ? S.of(context).fieldShouldNotBeEmpty
                          : null,
                      onChanged: (value) => nidController.text = value,
                    ),
                    SizedBox(
                      height: minHeight / 2,
                    ),
                    FormFieldStyle(
                      controller: dobController,
                      label: S.of(context).date_birth,
                      textInputType: TextInputType.number,
                      hasBottomBorder: true,
                      contentPadding: 0,
                      hint: "",
                      readOnly: true,
                      onTap: () {
                        _executeCalender();
                      },
                      validator: (input) => input!.isEmpty
                          ? S.of(context).fieldShouldNotBeEmpty
                          : null,
                      onChanged: (value) => dobController.text = value,
                    ),
                    SizedBox(
                      height: minHeight,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: MiniButton(
                            onPressed: () async {
                              // ref
                              //     .read(smsOTPProvider.notifier)
                              //     .update((state) => '987655');
                              Navigator.of(context).pop();
                            },
                            text: S.of(context).cancel,
                            isDefault: false,
                          ),
                        ),
                        Expanded(
                          child: MiniButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              widget.callback.formSubmitAction(
                                  nidController.text, dobController.text);
                            },
                            text: S.of(context).submit,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: minHeight,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _executeCalender() async {
    DateTime parseDate =
        DateFormat("dd-MMM-yyyy", "en_US").parse(dobController.text);

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: parseDate,
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          // data: ThemeData(
          // primarySwatch: Colors.lightGreen,
          // splashColor: Colors.black,
          // textTheme: const TextTheme(
          //   titleMedium: TextStyle(color: Colors.black),
          //   labelLarge: TextStyle(color: Colors.black),
          // ),
          // colorScheme: ColorScheme.light(
          //   primary: Theme.of(context).colorScheme.primary,
          //   primaryContainer: Colors.black,
          //   secondaryContainer: Colors.black,
          //   onSecondary: Colors.black,
          //   onPrimary: Colors.white,
          //   surface: Colors.black,
          //   onSurface: Colors.black,
          //   secondary: Colors.black,
          // ),
          // dialogBackgroundColor: Colors.white,
          // ),
          data: Theme.of(context).extension<CustomThemes>()?.themeData ??
              ThemeData.light(),
          child: child ?? const Text(""),
        );
      },
    );
    if (pickedDate != null) {
      log("PCD: $pickedDate");
      String formattedDate =
          DateFormat('dd-MMM-yyyy', "en_US").format(pickedDate);
      setState(() {
        dobController.text = formattedDate;
      });
    } else {
      Text(S.of(context).noDatePicked);
    }
  }
}

mixin OnNIDFormSubmitCallback {
  void formSubmitAction(String nid, String dob);
}
