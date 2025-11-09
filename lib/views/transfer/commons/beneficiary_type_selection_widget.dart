/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/beneficiary_selection_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';

// ignore: must_be_immutable
class BeneficiaryTypeSelectionWidget extends StatelessWidget {
  BeneficiaryTypeSelectionWidget(
      {super.key,
      required this.ref,
      required this.selectedBeneficiaryType,
      required this.selectedBeneficiaryPosi,
      required this.isEditEnable,
      required this.beneficiarySelectionCallback});

  final WidgetRef ref;
  final StateProvider<String> selectedBeneficiaryType;
  final StateProvider<int> selectedBeneficiaryPosi;
  final StateProvider<bool> isEditEnable;
  BeneficiarySelectionCallback beneficiarySelectionCallback;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        selectAccountCardTypeBottomSheet(context);
      },
      child: Row(
        children: [
          Expanded(
            child: Text(
              ref.watch(selectedBeneficiaryType),
              style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
            ),
          ),
          const TrailingDownArrorWidget()
        ],
      ),
    );
  }

  /*_showFavourite(BuildContext context) async {
    OverlayState overlayState = Overlay.of(context);
    OverlayEntry overlayEntry = OverlayEntry(builder: (context) {
      return const Center(
        child: Icon(
          Icons.favorite,
          color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
        ),
      );
    });
    overlayState.insert(overlayEntry);
    await Future.delayed(const Duration(seconds: 2));
    overlayEntry.remove();
  }*/

  //Source & Destination Type Selection Bottom Sheet
  Future<void> selectAccountCardTypeBottomSheet(context) async {
    List<CommonModel> response = await ref.read(transferTypeProvider.future);
    final selectedRadio = ref.read(selectedBeneficiaryPosi);
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        builder: (BuildContext bc) {
          return Padding(
            padding: Platform.isAndroid
                ? const EdgeInsets.only(bottom: 8)
                : const EdgeInsets.only(bottom: 44),
            child: Container(
              //clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16))),
              child: Wrap(
                children: <Widget>[
                  const BottomSheetTitle(
                    titleString: 'Select Beneficiary Type',
                  ),
                  ListTile(
                      leading: Icon(
                        Icons.account_balance,
                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(
                        response[0].name,
                        style: textTitleGray14.copyWith(
                                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      ),
                      trailing: Radio(
                          value: 0,
                          groupValue: selectedRadio,
                          activeColor: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                          hoverColor: AppColor.gray,
                          onChanged: null),
                      onTap: () {
                        ref.read(selectedAccountBenPositionInt.notifier).state =
                            -1;
                        ref.read(isEditEnable.notifier).state = true;
                        ref.read(selectedBeneficiaryType.notifier).state =
                            'Account Beneficiary';
                        ref.read(selectedBeneficiaryPosi.notifier).state = 0;
                        ref.read(selectedBeneficiary.notifier).state = '';
                        beneficiarySelectionCallback.onBeneficiarySelectOrInput(
                            '', '', 'ACCOUNT');
                        Navigator.pop(context);
                      }),
                  CustomDivider(
                    dividerColor: Colors.grey.shade300,
                    horizontalPadding: 16.0,
                  ),
                  ListTile(
                    leading: Icon(
                      Icons.credit_card,
                      color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                    ),
                    title: Text(
                      response[1].name,
                      style: textTitleGray14.copyWith(
                                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                    ),
                    trailing: Radio(
                        value: 1,
                        groupValue: selectedRadio,
                        activeColor: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
                        hoverColor: AppColor.gray,
                        onChanged: null),
                    onTap: () {
                      ref.read(selectedAccountBenPositionInt.notifier).state =
                          -1;

                      ref.read(isEditEnable.notifier).state = true;
                      ref.read(selectedBeneficiaryType.notifier).state =
                          'Card Beneficiary';
                      ref.read(selectedBeneficiaryPosi.notifier).state = 1;
                      ref.read(selectedBeneficiary.notifier).state = '';
                      beneficiarySelectionCallback.onBeneficiarySelectOrInput(
                          '', '', 'CARD');
                      Navigator.pop(context);
                    },
                  )
                ],
              ),
            ),
          );
        });
  }
}
