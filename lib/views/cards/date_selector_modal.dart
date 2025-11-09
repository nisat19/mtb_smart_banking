import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/custom_selector.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/address/model/address_response.dart';

class DateSelectorModal extends StatefulWidget {
  DateSelectorModal({super.key, required this.callback});
  DateSelectorCallback callback;
  @override
  State<DateSelectorModal> createState() => _DateSelectorModalState();
}

class _DateSelectorModalState extends State<DateSelectorModal> {
  int selectedMonth = 0;
  int selectedYear = 0;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.8),
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(5), topRight: Radius.circular(5))),
          padding: const EdgeInsets.all(8.0),
          child: Align(
              alignment: Alignment.center,
              child: Text(S.of(context).select_month_year,
                  style: textSemiLarge.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold))),
        ),
        SizedBox(
          height: minHeight,
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: CustomSelector(
                  labelText: S.of(context).month,
                  selectedIndex: 0,
                  items: CommonWidget.of(context).codeBasedDropdownMenu(
                      [ResponseData(name: "January", code: 1)]),
                  validator: (input) => selectedMonth == 0
                      ? S.of(context).fieldShouldNotBeEmpty
                      : null,
                  onChanged: (int? value) {
                    setState(() {
                      selectedMonth = value!;
                    });
                  },
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                child: CustomSelector(
                  labelText: S.of(context).year,
                  selectedIndex: 0,
                  items: CommonWidget.of(context).codeBasedDropdownMenu(
                      [ResponseData(name: "2023", code: 2023)]),
                  validator: (input) => selectedYear == 0
                      ? S.of(context).fieldShouldNotBeEmpty
                      : null,
                  onChanged: (int? value) {
                    setState(() {
                      selectedYear = value!;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: minHeight,
        ),
        Row(
          children: [
            Expanded(
              child: MiniButton(
                text: S.of(context).view,
                isDefault: false,
                radius: 5,
                onPressed: () {
                  widget.callback.onSubmitDate(
                      "$selectedMonth", "$selectedYear", DateAction.VIEW);
                },
              ),
            ),
            const SizedBox(
              width: 8,
            ),
            Expanded(
              child: MiniButton(
                text: S.of(context).donwload,
                isDefault: true,
                radius: 5,
                onPressed: () {
                  widget.callback.onSubmitDate(
                      "$selectedMonth", "$selectedYear", DateAction.DOWNLOAD);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

abstract class DateSelectorCallback {
  void onSubmitDate(String month, String year, DateAction action);
}

enum DateAction { VIEW, DOWNLOAD }
