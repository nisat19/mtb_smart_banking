/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class MonthYearSelectionWidget extends ConsumerStatefulWidget {
  late MonthYearSelectionCallback monthYearSelectionCallback;
  MonthYearSelectionWidget(
      {super.key, required this.monthYearSelectionCallback});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _MonthYearSelectionWidgetState();
}

class _MonthYearSelectionWidgetState
    extends ConsumerState<MonthYearSelectionWidget> {
  //RiverPod State variable declerations
  final selectedMonthProvider = StateProvider((ref) => 'Select Month');
  final selectedYearProvider = StateProvider((ref) => 'Select Year');
  final selectedMonthPosiProvider = StateProvider((ref) => -1);
  final selectedYearPosiProvider = StateProvider((ref) => -1);

  //Variable Decleration
  final Map<int, String> monthKeyValuePairs = {
    1: 'January',
    2: 'February',
    3: 'March',
    4: 'April',
    5: 'May',
    6: 'June',
    7: 'July',
    8: 'August',
    9: 'September',
    10: 'October',
    11: 'November',
    12: 'December',
  };
  // Get the current year
  int currentYear = DateTime.now().year;

  // Generate a list with the current year and the previous two years
  List<String> yearsList = [];

  @override
  Widget build(BuildContext context) {
    //year initialization
    yearsList.clear();
    yearsList.add(currentYear.toString());
    yearsList.add((currentYear - 1).toString());
    yearsList.add((currentYear - 2).toString());

    //Riverpod variable in watch mode
    final selectedMonth = ref.watch(selectedMonthProvider);
    final selectedYear = ref.watch(selectedYearProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: CustomStyle.of(context).getCBoxdecortion().copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.backgroundColor ??
                      Colors.white,
                ),
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                    child: Text(
                  "Statement Month",
                  style: textBody.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary),
                )),
                GestureDetector(
                  onTap: () {
                    _openMonthSelection();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.primaryAltarColor ??
                              Colors.white,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            selectedMonth,
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          SizedBox(
                            width: minHeight,
                          ),
                          Icon(FontAwesomeIcons.calendar,
                              size: 16,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Theme.of(context).colorScheme.primary)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: CustomStyle.of(context).getCBoxdecortion().copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.backgroundColor ??
                      Colors.white,
                ),
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                    child: Text(
                  "Statement Year",
                  style: textBody.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary),
                )),
                GestureDetector(
                  onTap: () {
                    _openYearSelection();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.primaryAltarColor ??
                              Colors.white,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            selectedYear,
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          SizedBox(
                            width: minHeight,
                          ),
                          Icon(FontAwesomeIcons.calendar,
                              size: 16,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Theme.of(context).colorScheme.primary)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  //Month Selection Bottom Sheet
  void _openMonthSelection() {
    final selectedRadio = ref.read(selectedMonthPosiProvider);
    // Convert map entries to a list
    List<MapEntry<int, String>> monthList = monthKeyValuePairs.entries.toList();
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 250,
          child: Column(
            children: [
              const BottomSheetTitle(
                titleString: 'Select Month',
              ),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: monthList.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        ListTile(
                          title: Text(monthList[index].value),
                          onTap: () {
                            ref.read(selectedMonthProvider.notifier).state =
                                monthList[index].value;
                            widget.monthYearSelectionCallback.isMonthSelection(
                                monthList[index].value,
                                monthList[index].key.toString());
                            ref.read(selectedMonthPosiProvider.notifier).state =
                                index;
                            Navigator.pop(context);
                          },
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                        ),
                        Visibility(
                          visible: index != monthList.length - 1,
                          child: const CustomDivider(
                              dividerColor: AppColor.platinumGray,
                              horizontalPadding: 8.0),
                        )
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  //Year Selection Bottom Sheet
  void _openYearSelection() {
    final selectedRadio = ref.read(selectedYearPosiProvider);
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 250,
          child: Column(
            children: [
              const BottomSheetTitle(
                titleString: 'Select Year',
              ),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: yearsList.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        ListTile(
                          title: Text(
                            yearsList[index],
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          onTap: () {
                            ref.read(selectedYearProvider.notifier).state =
                                yearsList[index];
                            widget.monthYearSelectionCallback.isYearSelection(
                                yearsList[index], yearsList[index]);
                            ref.read(selectedYearPosiProvider.notifier).state =
                                index;
                            Navigator.pop(context);
                          },
                          trailing: Radio(
                              value: index,
                              groupValue: selectedRadio,
                              activeColor:
                                  Theme.of(context).colorScheme.primary,
                              hoverColor: AppColor.gray,
                              onChanged: null),
                        ),
                        Visibility(
                          visible: index != yearsList.length - 1,
                          child: const CustomDivider(
                              dividerColor: AppColor.platinumGray,
                              horizontalPadding: 8.0),
                        )
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

//Month Year Call Back Mixin
mixin MonthYearSelectionCallback {
  void isMonthSelection(String monthName, String monthId);
  void isYearSelection(String yearName, String yearId);
}
