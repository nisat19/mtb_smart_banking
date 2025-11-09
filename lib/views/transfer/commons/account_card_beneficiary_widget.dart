/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/beneficiary_type_selection_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/dom/account_holder_name.dart';
import 'package:mtb_smart_banking/views/transfer/dom/card_holder_name.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OtherMTBAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class AccountCardBeneficiaryWidget extends ConsumerStatefulWidget {
  final BeneficiarySelectionCallback beneficiarySelectionCallback;
  final IsSaveAsBeneficiaryCallback isSaveAsBeneficiaryCallback;
  const AccountCardBeneficiaryWidget(this.isSaveAsBeneficiaryCallback,
      {super.key, required this.beneficiarySelectionCallback});

  @override
  ConsumerState<AccountCardBeneficiaryWidget> createState() =>
      _AccountCardBeneficiaryWidgetState();
}

class _AccountCardBeneficiaryWidgetState
    extends ConsumerState<AccountCardBeneficiaryWidget> {
  final inputBeneficiaryAccountCardController = TextEditingController();
  final inputNickNameController = TextEditingController();
  final isBeneficiaryNameDisplay = StateProvider<bool>((ref) => false);
  final receiverAccountHolderName = StateProvider<String>((ref) => '');
  late FocusNode beneficiaryFieldFocus;
  final selectedBeneficiaryType =
      StateProvider<String>((ref) => 'Select Beneficiary Type');
  final selectedSourceTypeInt = StateProvider((ref) => -1);
  final isBeneficiaryEditEnable = StateProvider<bool>((ref) => false);
  final isSaveAsBeneficiaryChecked = StateProvider((ref) => false);

  @override
  void initState() {
    inputBeneficiaryAccountCardController.addListener(() {
      if (ref.read(selectedSourceTypeInt) == 0) {
        if (inputBeneficiaryAccountCardController.text.length == 13) {
          getAccountHolderName(
              context, inputBeneficiaryAccountCardController.text);
        } else {
          widget.beneficiarySelectionCallback.onBeneficiarySelectOrInput('', '',
              ref.read(selectedSourceTypeInt) == 0 ? 'ACCOUNT' : 'CARD');
        }
      } else {
        log("Outside: ${inputBeneficiaryAccountCardController.text.length}");
        if (inputBeneficiaryAccountCardController.text.length == 16) {
          getCardHolderName(
              context, inputBeneficiaryAccountCardController.text, 'OWN');
        } else {
          widget.beneficiarySelectionCallback.onBeneficiarySelectOrInput('', '',
              ref.read(selectedSourceTypeInt) == 0 ? 'ACCOUNT' : 'CARD');
        }
      }
    });
    beneficiaryFieldFocus = FocusNode();

    inputNickNameController.addListener(() {
      widget.isSaveAsBeneficiaryCallback.isSaveAsBeneficiaryClickListener(
          true,
          inputNickNameController.text.trim(),
          ref.read(receiverAccountHolderName));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: EdgeInsets.all(8.0),
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        child: Column(
          children: [
            BeneficiaryTypeSelectionWidget(
              ref: ref,
              selectedBeneficiaryType: selectedBeneficiaryType,
              selectedBeneficiaryPosi: selectedSourceTypeInt,
              isEditEnable: isBeneficiaryEditEnable,
              beneficiarySelectionCallback: widget.beneficiarySelectionCallback,
            ),
            Visibility(
              visible: ref.watch(selectedSourceTypeInt) != -1,
              child: Container(
                width: double.infinity,
                alignment: Alignment.center,
                margin: const EdgeInsets.only(top: 16),
                child: Text(S.of(context).receiver_acc_card_no,
                    style:
                        textSmall.copyWith(fontSize: 14, color: AppColor.gray)),
              ),
            ),
            Visibility(
              visible: ref.watch(selectedSourceTypeInt) != -1,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                        textAlign: TextAlign.center,
                        textAlignVertical: TextAlignVertical.center,
                        controller: inputBeneficiaryAccountCardController,
                        focusNode: beneficiaryFieldFocus,
                        keyboardType: TextInputType.number,
                        enabled: ref.watch(isBeneficiaryEditEnable),
                        autofillHints: const [AutofillHints.oneTimeCode],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return S.of(context).field_required;
                          } else if (value.length < 11) {
                            return 'Not valid Acc/Card No';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: S.of(context).enter_receiver_acc_card_no,
                          hintStyle: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          border: InputBorder.none,
                        ),
                         style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(16),
                          FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                        ]),
                  ),
                  IconButton(
                      onPressed: () {
                        if (ref.read(selectedSourceTypeInt) == 0) {
                          if (inputBeneficiaryAccountCardController
                                  .text.length <
                              11) {
                            showCustomSnackBar(
                                context, S.of(context).not_valid_number,
                                isWarning: true);
                            beneficiaryFieldFocus.requestFocus();
                          } else {
                            getAccountHolderName(context,
                                inputBeneficiaryAccountCardController.text);
                          }
                        } else {
                          if (inputBeneficiaryAccountCardController
                                  .text.length <
                              16) {
                            showCustomSnackBar(
                                context, S.of(context).not_valid_number,
                                isWarning: true);
                            beneficiaryFieldFocus.requestFocus();
                          } else {
                            getCardHolderName(
                                context,
                                inputBeneficiaryAccountCardController.text,
                                'OWN');
                          }
                        }
                      },
                      icon: Icon(
                        Icons.search,
                         color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                        size: 32,
                      ))
                ],
              ),
            ),
            if (ref.watch(isBeneficiaryNameDisplay))
              Center(
                child: Column(
                  children: [
                    Text('Receiver Account Holder Name', style: textSmall),
                    Text(
                      ref.watch(receiverAccountHolderName),
                      style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: ref.watch(isSaveAsBeneficiaryChecked),
                          activeColor: Theme.of(context)
                              .colorScheme
                              .primary, // Color when checked
                          checkColor: Colors.white,
                          onChanged: (value) {
                            ref
                                .read(isSaveAsBeneficiaryChecked.notifier)
                                .state = value!;
                            if (!value) {
                              widget.isSaveAsBeneficiaryCallback
                                  .isSaveAsBeneficiaryClickListener(
                                      false, '', '');
                            }
                          },
                        ), //'Save as Beneficiary'
                        Text('Save as Beneficiary',
                            style: textSmall.copyWith(color: AppColor.gray)),
                      ],
                    ),
                    if (ref.watch(isSaveAsBeneficiaryChecked))
                      TextFormField(
                        textAlign: TextAlign.center,
                        textAlignVertical: TextAlignVertical.center,
                        controller: inputNickNameController,
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Nick name required for save';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: S.of(context).enter_nick_name,
                          hintStyle: textSmall.copyWith(
                              color: AppColor.gray, fontSize: 14),
                          border: InputBorder.none,
                        ),
                        style: textSmall.copyWith(
                            color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary, fontSize: 14),
                      ),
                  ],
                ),
              )
          ],
        ),
      ),
    );
  }

  //Acount Holder Name by account
  Future<void> getAccountHolderName(context, String accountNumber) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    AccountHolderNameServiceResponseDOM responseDOM =
        await ref.read(mtbAccountHolderNameIBMWProvider(accountNumber).future);
    AppHelper.hideLoader(loader);
    if (responseDOM.globalResponse.isValid!) {
      ref.read(receiverAccountHolderName.notifier).state =
          responseDOM.data!.accountName ?? '';
      ref.read(isBeneficiaryNameDisplay.notifier).state = true;
      widget.beneficiarySelectionCallback.onBeneficiarySelectOrInput(
          accountNumber,
          '',
          ref.read(selectedSourceTypeInt) == 0 ? 'ACCOUNT' : 'CARD');
    } else {
      ref.read(receiverAccountHolderName.notifier).state = '';
      ref.read(isBeneficiaryNameDisplay.notifier).state = false;
      AppHelper.handleExecutionFailed(context, responseDOM.globalResponse);
      widget.beneficiarySelectionCallback.onBeneficiarySelectOrInput(
          '', '', ref.read(selectedSourceTypeInt) == 0 ? 'ACCOUNT' : 'CARD');
    }
  }

  //Card Holder name by Card Number and bank type
  Future<void> getCardHolderName(
      context, String cardNumber, String bankType) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    CardHolderNameNewResponsetDOM responseDOM = await ref.read(
        mtbCardHolderNameIBMWProvider(Tuple2(cardNumber, bankType)).future);
    AppHelper.hideLoader(loader);
    if (responseDOM.globalResponse.isValid!) {
      ref.read(receiverAccountHolderName.notifier).state =
          responseDOM.data!.nameOnCard ?? '';
      ref.read(isBeneficiaryNameDisplay.notifier).state = true;
      widget.beneficiarySelectionCallback.onBeneficiarySelectOrInput(cardNumber,
          '', ref.read(selectedSourceTypeInt) == 0 ? 'ACCOUNT' : 'CARD');
    } else {
      ref.read(receiverAccountHolderName.notifier).state = '';
      ref.read(isBeneficiaryNameDisplay.notifier).state = false;
      AppHelper.handleExecutionFailed(context, responseDOM.globalResponse);
      widget.beneficiarySelectionCallback.onBeneficiarySelectOrInput(
          '', '', ref.read(selectedSourceTypeInt) == 0 ? 'ACCOUNT' : 'CARD');
    }
  }
}

mixin IsSaveAsBeneficiaryCallback {
  void isSaveAsBeneficiaryClickListener(
      bool isChecked, String beneficiaryNickName, String beneficiaryName);
}
