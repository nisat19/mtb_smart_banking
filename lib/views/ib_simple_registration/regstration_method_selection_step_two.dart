/*
 * Created on Wed Jan 06 2024
 *
 * Author Name : Nadia Akbar Tumpa, C2258
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_account_summary_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/view_model/simple_registration_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class RegstrationMethodSelectionStepTwo extends ConsumerStatefulWidget {
  final SelfRegistrationInfo registrationInfo;

  const RegstrationMethodSelectionStepTwo(
      {super.key, required this.registrationInfo});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _RegstrationMethodSelectionStepTwoState();
}

class _RegstrationMethodSelectionStepTwoState
    extends ConsumerState<RegstrationMethodSelectionStepTwo> {
  int selectedCardIndex = -1;
  List<AccountSummaryResponseData> listData = [];

  @override
  Widget build(BuildContext context) {
    final regAccountOrCardSummaryListProvider = ref.watch(
      regAccountSummaryListProvider(widget.registrationInfo),
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
        statusBarBrightness:
            Theme.of(context).extension<CustomThemes>()?.themeMode ??
                Brightness.light,
      ),
      child: Scaffold(
        backgroundColor:
            Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).self_registration, true),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      "Dear Customer, according to your input, below is/are the card(s) information we have found",
                      style: textMedium.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      textAlign: TextAlign.left,
                    ),
                  ),
                  regAccountOrCardSummaryListProvider.when(
                    data: (data) {
                      listData = data.data ?? [];
                      return listData.isNotEmpty
                          ? Expanded(
                              child: ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: listData.length,
                                itemBuilder: (context, index) {
                                  final itemData = listData[index];
                                  return Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                      vertical: 8.0,
                                    ),
                                    padding: const EdgeInsets.all(8.0),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: selectedCardIndex == index
                                            ? Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary
                                            : Colors.grey,
                                        width: 1,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    child: InkWell(
                                      onTap: () {
                                        setState(() {
                                          selectedCardIndex = index;
                                        });
                                      },
                                      child: Row(
                                        children: [
                                          Radio<int>(
                                            value: index,
                                            groupValue: selectedCardIndex,
                                            onChanged: null,
                                          ),
                                          const SizedBox(width: 16.0),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  itemData.cardAccountNum ?? "",
                                                  style: textBody.copyWith(
                                                    fontSize: 16.0,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                const SizedBox(height: 4.0),
                                                Text(
                                                  itemData.accountName ?? "",
                                                  style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                ),
                                                const SizedBox(height: 4.0),
                                                Text(
                                                  itemData.accountModule ?? "",
                                                  style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                // radioItemView(),
                              ),
                            )
                          : noDataFoundWidget(context, 
                              data.globalResponse.executionMessage!);
                    },
                    error: (error, stacktrace) {
                      return noDataFoundWidget(context, error.toString());
                    },
                    loading: () {
                      return Center(
                          child: Lottie.asset("assets/json/ic_mtb_loader.json",
                              height: 150.0));
                    },
                  ),
                  if (listData.isNotEmpty)
                    SizedBox(
                      width: double.infinity,
                      child: CustomButton(
                        onPressed: selectedCardIndex != -1
                            ? () {
                                AccountSummaryResponseData accountData =
                                    listData[selectedCardIndex];

                                SelfRegistrationInfo info =
                                    SelfRegistrationInfo(
                                        selfRegistrationReferenceNo: widget
                                            .registrationInfo
                                            .selfRegistrationReferenceNo,
                                        verificationDataResponse:
                                            widget.registrationInfo
                                                .verificationDataResponse,
                                        os: widget.registrationInfo.os,
                                        browser:
                                            widget.registrationInfo.browser,
                                        mobileNumber: widget
                                            .registrationInfo.mobileNumber,
                                        registrationBy: accountData.accountType,
                                        userName: '',
                                        userPassword: '',
                                        userPasswordReType: '',
                                        accountNumber:
                                            accountData.accountNumber,
                                        otpReferenceCode: '');
                                Navigator.of(context).pushNamed(
                                    '/RegistrationUserInfoInputStepThree',
                                    arguments: info);
                              }
                            : null,
                        text: S.of(context).continue_text,
                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
