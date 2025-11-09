/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class OtherBankAccountNumberWidget extends StatefulWidget {
  OtherBankAccountInfoCallback otherBankAccountInfoCallback;
  OtherBankAccountNumberWidget(
      {super.key, required this.otherBankAccountInfoCallback});

  @override
  State<OtherBankAccountNumberWidget> createState() =>
      _OtherBankAccountNumberWidgetState();
}

class _OtherBankAccountNumberWidgetState
    extends State<OtherBankAccountNumberWidget> {
  final inputBeneficiaryAccountController = TextEditingController();
  final inputBeneficiaryAccountNameController = TextEditingController();

  @override
  void initState() {
    inputBeneficiaryAccountController.addListener(() {
      widget.otherBankAccountInfoCallback.onAccountNameEdited(
        inputBeneficiaryAccountController.text.trim(),
        inputBeneficiaryAccountNameController.text.trim(),
      );
    });
    inputBeneficiaryAccountNameController.addListener(() {
      widget.otherBankAccountInfoCallback.onAccountNameEdited(
        inputBeneficiaryAccountController.text.trim(),
        inputBeneficiaryAccountNameController.text.trim(),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widgetTitle(context,"Beneficiary Information"),
          Container(
            decoration: CustomStyle.of(context).getCBoxdecortion(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    // textAlign: TextAlign.center,
                    textAlignVertical: TextAlignVertical.center,
                    controller: inputBeneficiaryAccountNameController,

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return S.of(context).field_required;
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: S.of(context).enter_beneficiary_account_name,
                      hintStyle:
                          textBody.copyWith(color: AppColor.gray, fontSize: 14),
                      border: InputBorder.none,
                    ),
                    style: textBody.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary, fontSize: 14),
                  ),
                  CustomDivider(
                      dividerColor: Colors.grey.shade300, horizontalPadding: 0),
                  TextFormField(
                      // textAlign: TextAlign.center,
                      textAlignVertical: TextAlignVertical.center,
                      controller: inputBeneficiaryAccountController,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return S.of(context).field_required;
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText:
                            S.of(context).enter_beneficiary_account_number,
                        hintStyle: textBody.copyWith(
                            color: AppColor.gray, fontSize: 14),
                        border: InputBorder.none,
                      ),
                      style:
                          textBody.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary, fontSize: 14),
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(20),
                        FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                      ]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

mixin OtherBankAccountInfoCallback {
  void onAccountNameEdited(String acountNumber, String accountName);
}
