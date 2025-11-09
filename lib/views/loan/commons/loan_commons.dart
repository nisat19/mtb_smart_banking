/*
 * Created on Thu Feb 17 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/services/services_impl.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

//Icon Button with border
//ignore: must_be_immutable
class IconButtonWIthBorder extends StatelessWidget {
  IconData icons;
  VoidCallback buttonCallBack;
  IconButtonWIthBorder({
    super.key,
    required this.icons,
    required this.buttonCallBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColor.gray, width: 2)),
        child: IconButton(onPressed: buttonCallBack, icon: Icon(icons)));
  }
}

//Tenor Selectin widget

class TenorSelectionWidget extends ConsumerWidget {
  final tenorList = [
    '3 months',
    '6 months',
    '9 months',
    '12 months',
    '18 months',
    '24 months'
  ];

  final selectedTenor = StateProvider((ref) => '3 months');
  TenorSelectionWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Tenor'),
        const SizedBox(
          height: 8,
        ),
        Align(
          alignment: Alignment.center,
          child: Wrap(
            children: [
              tenorListTile(tenorList.elementAt(0), ref),
              tenorListTile(tenorList.elementAt(1), ref),
              tenorListTile(tenorList.elementAt(2), ref),
              tenorListTile(tenorList.elementAt(3), ref),
              tenorListTile(tenorList.elementAt(4), ref),
              tenorListTile(tenorList.elementAt(5), ref),
            ],
          ),
        )
      ],
    );
  }

  GestureDetector tenorListTile(String tileValue, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        ref.read(selectedTenor.notifier).state = tileValue;
      },
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Container(
          decoration: BoxDecoration(
              color: ref.watch(selectedTenor) == tileValue
                  ? AppColor.cardFiveGrStart
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                  color: ref.watch(selectedTenor) == tileValue
                      ? Colors.transparent
                      : AppColor.gray,
                  width: 1)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(
              tileValue,
              style: textBody.copyWith(
                  fontSize: 12,
                  color: ref.watch(selectedTenor) == tileValue
                      ? Colors.white
                      : AppColor.gray),
            ),
          ),
        ),
      ),
    );
  }
}

//?Global State Variable that hold state for app life cycle for this widget
final selectedValue = StateProvider<String>((ref) => '');
final selectedValuePosition = StateProvider<int>((ref) => -1);

//ignore: must_be_immutable
class StringItemSelectionBottomSheet extends ConsumerWidget {
  String title;
  List<String> valueList;
  StringItemSelectionBottomSheetCallback callback;
  StringItemSelectionBottomSheet(
      {super.key,
      required this.title,
      required this.valueList,
      required this.callback});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            children: [
              GestureDetector(
                onTap: () => {selectValueFromBottomSheet(context, ref)},
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        ref.watch(selectedValue).isEmpty
                            ? 'Select $title'
                            : ref.watch(selectedValue),
                        style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    const TrailingDownArrorWidget()
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  //?Bottom Sheet for Selection Value
  //Source & Destination Type Selection Bottom Sheet
  Future<void> selectValueFromBottomSheet(context, WidgetRef ref) async {
    List<String> list = valueList;
    final selectedRadio = ref.read(selectedValuePosition);
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        builder: (BuildContext bc) {
          return ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                if (index == 0) {
                  return BottomSheetTitle(titleString: 'Select $title');
                } else {
                  return ListTile(
                      title: Text(
                        list[index - 1],
                        style: textTitleGray14.copyWith(
                                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      ),
                      trailing: Radio(
                          value: index - 1,
                          groupValue: selectedRadio,
                          activeColor: Theme.of(context).colorScheme.primary,
                          hoverColor: AppColor.gray,
                          onChanged: null),
                      onTap: () {
                        ref.read(selectedValuePosition.notifier).state =
                            index - 1;
                        ref.read(selectedValue.notifier).state =
                            list[index - 1];
                        callback.onStringValueSelected(
                            list[index - 1], index - 1);
                        Navigator.pop(context);
                      });
                }
              },
              separatorBuilder: (context, index) => CustomDivider(
                    dividerColor: Colors.grey.shade300,
                    horizontalPadding: 0,
                  ),
              itemCount: list.length + 1);
        });
  }
}

//? Bottom Sheet value selection call back mixin
mixin StringItemSelectionBottomSheetCallback {
  void onStringValueSelected(String value, int intPosition);
}

final selectedAccountNo = StateProvider<String>((ref) => '');
final selectedAccountCardPositionInt = StateProvider((ref) => -1);

// ? Select Source Account Combo with bottom Sheet
//ignore: must_be_immutable
class SourceAccountComboWithBottomSheet extends ConsumerWidget {
  SourceAccountComboWithBottomSheetCallback callback;
  SourceAccountComboWithBottomSheet({super.key, required this.callback});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedAccNo = ref.watch(selectedAccountNo);
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          children: [
            GestureDetector(
              onTap: () => {_sourceAccountComboBottomSheet(context, ref)},
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      selectedAccNo.isEmpty
                          ? 'Select Linked Account'
                          : ref.read(selectedAccountNo),
                      style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                    ),
                  ),
                  const TrailingDownArrorWidget()
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  //Source & Destination Account Or Card Selection Bottom Sheet
  Future<void> _sourceAccountComboBottomSheet(context, WidgetRef ref) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    final selectedRadio = ref.read(selectedAccountCardPositionInt);

    Tuple2<dynamic, String> data =
        await ref.read(mtbSourceAccountsProvider('SOURCE').future);
    AppHelper.hideLoader(loader);
    if (data.item1.isNotEmpty) {
      showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          builder: (BuildContext bc) {
            return Column(
              children: [
                const BottomSheetTitle(titleString: 'Select Account'),
                ListView.separated(
                    separatorBuilder: (context, index) => const Divider(
                          color: AppColor.lightGray,
                        ),
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 44),
                    itemCount: data.item1.length,
                    itemBuilder: (BuildContext context, int index) {
                      AccountInfoData singleData = data.item1[index];
                      return ListTile(
                        leading: Image.asset(
                          'assets/png/ic_mtb_logo_red.png',
                          width: 48,
                        ),
                        trailing: Radio(
                            value: index,
                            groupValue: selectedRadio,
                            activeColor: Theme.of(context).colorScheme.primary,
                            hoverColor: AppColor.gray,
                            onChanged: null),
                        title: Text(
                          singleData.accountNo ?? '',
                          style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                        ),
                        subtitle: Text(
                          singleData.accountProductName ?? '',
                          style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                        ),
                        onTap: () {
                          ref
                              .read(selectedAccountCardPositionInt.notifier)
                              .state = index;
                          ref.read(selectedAccountNo.notifier).state =
                              '${singleData.accountNo} : ${singleData.accountProductName}';
                          log('Selected Account ${ref.read(selectedAccountNo)}');
                          callback.onSourceAccountSelection(
                              singleData.accountNo ?? '');

                          Navigator.pop(context);
                        },
                      );
                    }),
              ],
            );
          });
    } else if (data.item2.isNotEmpty) {
      showCustomSnackBar(context, data.item2, isError: true);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process, isError: true);
    }
  }
}

//? Source Account Selection Callback
mixin SourceAccountComboWithBottomSheetCallback {
  void onSourceAccountSelection(String accountNo);
}
