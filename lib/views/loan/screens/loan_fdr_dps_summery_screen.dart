// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_request_dom.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class LoanFdrDpsSummeryScreen extends StatelessWidget {
  late LoanRequestData loanData;
  LoanFdrDpsSummeryScreen({
    super.key,
    required this.loanData,
  });

  @override
  Widget build(BuildContext context) {
    List<String> lienAccounts = loanData.fundingAccounts!.split(',');
    log('Lien Account Length : ${lienAccounts.length}');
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
            extendedAppbar(context, S.of(context).loan_againts_fdr_dps, false),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Lien Accounts List',
                              style: textBody.copyWith(
                                fontSize: 16,
                              ),
                            ),
                            ListView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                itemCount: lienAccounts.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Text(
                                    lienAccounts[index],
                                    textAlign: TextAlign.end,
                                    style: textBody.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary),
                                  );
                                }),
                            CustomDivider(
                              dividerColor: Colors.grey.shade300,
                              horizontalPadding: 8,
                              verticalPadding: 16,
                            ),
                            historyRow(
                                context,
                                'Total Loan Amount',
                                double.parse(loanData.loanAmount ?? '0.0')
                                    .getCurrencyFormatedText()),
                            CustomDivider(
                              dividerColor: Colors.grey.shade300,
                              horizontalPadding: 8,
                              verticalPadding: 16,
                            ),
                            historyRow(
                                context,
                                'Installment',
                                double.parse(loanData.emi ?? '0.0')
                                    .getCurrencyFormatedText()),
                            CustomDivider(
                              dividerColor: Colors.grey.shade300,
                              horizontalPadding: 8,
                              verticalPadding: 16,
                            ),
                            historyRow(context, 'Interest Rate',
                                '${loanData.interestRate}%'),
                            CustomDivider(
                              dividerColor: Colors.grey.shade300,
                              horizontalPadding: 8,
                              verticalPadding: 16,
                            ),
                            historyRow(
                                context,
                                'Total Pay',
                                double.parse(loanData.totalPay ?? '0.0')
                                    .getCurrencyFormatedText()),
                            CustomDivider(
                              dividerColor: Colors.grey.shade300,
                              horizontalPadding: 8,
                              verticalPadding: 16,
                            ),
                            historyRow(context, 'Tenor Months',
                                (loanData.tenure ?? 0 * 12).toString()),
                            CustomDivider(
                              dividerColor: Colors.grey.shade300,
                              horizontalPadding: 8,
                              verticalPadding: 16,
                            ),
                            historyRow(context, 'Linked Account',
                                loanData.linkedAccount ?? '')
                          ],
                        ),
                      ),
                    ),
                  ),
                  CustomButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                          '/FdrDpsTermConditionScreen',
                          arguments: loanData);
                    },
                    text: S.of(context).confirm,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row historyRow(BuildContext context, String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: textBody.copyWith(
            fontSize: 16,
          ),
        ),
        Text(
          value,
          style: textBody.copyWith(
              color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold),
        )
      ],
    );
  }
}
