/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

final calenderFromDate = StateProvider((ref) => '');
final calenderToDate = StateProvider((ref) => '');

// ignore: must_be_immutable
class AccountStatementBottomSheetWidget extends ConsumerWidget {
  final AccountStatementButtonCallback buttonCallback;

  const AccountStatementBottomSheetWidget(this.buttonCallback, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var calenderFromDateString = ref.watch(calenderFromDate);
    var calenderToDateString = ref.watch(calenderToDate);
    return Wrap(
      children: [
        Column(
          children: [
            const BottomSheetTitle(
              titleString: 'Select From & To Date',
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(S.of(context).from_date),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Text(S.of(context).to_date),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                          builder: (BuildContext context, Widget? child) {
                            return Theme(
                              data: ThemeData(
                                  primaryColor:
                                      Theme.of(context).colorScheme.primary,
                                  colorScheme: ColorScheme.light(
                                      primary: Theme.of(context)
                                          .colorScheme
                                          .primary),
                                  buttonTheme: const ButtonThemeData(
                                      textTheme: ButtonTextTheme.primary)),
                              child: child ?? Text(''),
                            );
                          },
                        );
                        if (pickedDate != null) {
                          String formattedDate =
                              DateFormat('dd-MM-yyyy', "en_US")
                                  .format(pickedDate);

                          ref.read(calenderFromDate.notifier).state =
                              formattedDate;
                        } else {
                          if (context.mounted) {
                            showCustomSnackBar(
                                context, S.of(context).noDatePicked);
                          }
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColor.platinumGray,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0)),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                calenderFromDateString.isEmpty
                                    ? 'Select Date'
                                    : calenderFromDateString,
                                    style: textSmall.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
),
                              ),
                              Icon(
                                FontAwesomeIcons.calendar,
                                size: 16, color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                          builder: (BuildContext context, Widget? child) {
                            return Theme(
                              data: ThemeData(
                                  primaryColor:
                                      Theme.of(context).colorScheme.primary,
                                  colorScheme: ColorScheme.light(
                                      primary: Theme.of(context)
                                          .colorScheme
                                          .primary),
                                  buttonTheme: const ButtonThemeData(
                                      textTheme: ButtonTextTheme.primary)),
                              child: child ?? Text(''),
                            );
                          },
                        );
                        if (pickedDate != null) {
                          String formattedDate =
                              DateFormat('dd-MM-yyyy', "en_US")
                                  .format(pickedDate);

                          ref.read(calenderToDate.notifier).state =
                              formattedDate;
                        } else {
                          if (context.mounted) {
                            showCustomSnackBar(
                                context, S.of(context).noDatePicked);
                          }
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColor.platinumGray,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0)),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                calenderToDateString.isEmpty
                                    ? 'Select Date'
                                    : calenderToDateString,
                                style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                              ),
                              Icon(
                                FontAwesomeIcons.calendar,
                                size: 16, color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 8.0,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: MiniButton(
                    onPressed: calenderFromDateString.isNotEmpty &&
                            calenderToDateString.isNotEmpty
                        ? () {
                            buttonCallback.onViewPressed(
                                calenderFromDateString, calenderToDateString);
                          }
                        : null,
                    text: S.of(context).view,
                    color: AppColor.gradient15Start,
                    radius: 8,
                  ),
                ),
                Expanded(
                  child: MiniButton(
                    onPressed: calenderFromDateString.isNotEmpty &&
                            calenderToDateString.isNotEmpty
                        ? () {
                            buttonCallback.onDownloadPressed(
                                calenderFromDateString, calenderToDateString);
                          }
                        : null,
                    text: S.of(context).donwload,
                    color: AppColor.gradient15End,
                    radius: 8,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: Platform.isAndroid ? 8.0 : 44.0,
            ),
          ],
        ),
      ],
    );
  }

}

//Account Statement Button Callback
mixin AccountStatementButtonCallback {
  void onViewPressed(String calenderFromDate, String calenderToDate);
  void onDownloadPressed(String calenderFromDate, String calenderToDate);
}
