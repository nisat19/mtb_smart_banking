/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/dotted_separator.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transaction_limits/viewmodels/transaction_limit_viewmodel.dart';
import 'package:mtb_smart_banking/views/transaction_limits/widgets/horizontal_progress_widget.dart';
import 'package:mtb_smart_banking/views/transaction_limits/widgets/transaction_type_selection_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

class Transactionlimitsscreen extends ConsumerStatefulWidget {
  const Transactionlimitsscreen({super.key});

  @override
  ConsumerState<Transactionlimitsscreen> createState() =>
      _TransactionlimitsscreenState();
}

class _TransactionlimitsscreenState
    extends ConsumerState<Transactionlimitsscreen>
    implements TransactoinTypeSelectionCallback {
  final selectedTransactionTypeProfileIdProvider = StateProvider((ref) => '');

  late List<NameValuePairModel> limitDetails = [];
  @override
  Widget build(BuildContext context) {
    final transactionProfileId =
        ref.watch(selectedTransactionTypeProfileIdProvider);
    final cardLimitDetails =
        ref.watch(transactionLimitProvider(transactionProfileId));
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
            extendedAppbar(context, S.of(context).transaction_limits, false),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.backgroundColor ??
                      Colors.white,
                  padding: const EdgeInsets.all(8.0),
                  width: double.infinity,
                  child: Column(
                    children: [
                      TransactionTypeSelectionWidget(
                          transactoinTypeSelectionCallback: this),
                      SizedBox(
                        height: minHeight,
                      ),
                      cardLimitDetails.when(
                          data: (data) {
                            if (data.globalResponse!.isValid! &&
                                data.data != null) {
                              final limitData = data.data!;

                              //Progress Calculation
                              double remainTransferAmt = double.parse(
                                      limitData.amountOfRemainingTransaction ??
                                          '0') *
                                  100;
                              remainTransferAmt = remainTransferAmt /
                                  double.parse(limitData.totalMaxAmount ?? '0');

                              remainTransferAmt = double.parse(
                                  remainTransferAmt.toStringAsFixed(2));
                              int intAmtPercentage = remainTransferAmt.toInt();

                              int intProgressAmountPercentage =
                                  100 - intAmtPercentage;

                              // transaction number count
                              int numberOfTransDue = (int.parse(limitData
                                              .numberOfRemainingTransaction ??
                                          '0') *
                                      100) ~/
                                  int.parse(limitData.maxCount ?? '0');
                              int numberOfTransDone = 100 - numberOfTransDue;

                              //formating limit details
                              limitDetails = [
                                NameValuePairModel(
                                    name: 'Maximum amount per transaction',
                                    value: AppHelper.getCurrencyFormatedText(
                                        double.parse(limitData
                                                .singleTransactionMaxAmount ??
                                            '0.0'),
                                        S.of(context).currency_bdt)),
                                NameValuePairModel(
                                    name: 'Per day number of transaction',
                                    value: limitData.maxCount ?? ''),
                                NameValuePairModel(
                                    name: 'Daily maximum transaction amount',
                                    value: AppHelper.getCurrencyFormatedText(
                                        double.parse(
                                            limitData.totalMaxAmount ?? '0.0'),
                                        S.of(context).currency_bdt)),
                                NameValuePairModel(
                                    name: 'Remaining daily transactoin',
                                    value: limitData
                                            .numberOfRemainingTransaction ??
                                        ''),
                                NameValuePairModel(
                                    name: 'Remaining daily amount',
                                    value: AppHelper.getCurrencyFormatedText(
                                        double.parse(limitData
                                                .amountOfRemainingTransaction ??
                                            '0.0'),
                                        S.of(context).currency_bdt))
                              ];
                              return Card(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.backgroundColor ??
                                    Colors.white,
                                child: Column(children: [
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          limitData.profileName ?? "",
                                          style: textBodyBold,
                                        ),
                                        const SizedBox(
                                          height: 16.0,
                                        ),
                                        HorizontalProgressWidget(
                                          progress: numberOfTransDone <=
                                                  intProgressAmountPercentage
                                              ? intProgressAmountPercentage
                                              : numberOfTransDone,
                                          progressColor: numberOfTransDone <=
                                                  intProgressAmountPercentage
                                              ? (intProgressAmountPercentage >
                                                          60 &&
                                                      intProgressAmountPercentage <=
                                                          80)
                                                  ? Colors.yellow
                                                  : intProgressAmountPercentage >
                                                          80
                                                      ? Colors.red
                                                      : Colors.green
                                              : (numberOfTransDone > 60 &&
                                                      numberOfTransDone <= 80)
                                                  ? Colors.yellow
                                                  : numberOfTransDone > 80
                                                      ? Colors.red
                                                      : Colors.green,
                                        ),
                                        const SizedBox(
                                          height: 16.0,
                                        ),
                                        Text(
                                          '${limitData.numberOfRemainingTransaction} out of ${limitData.maxCount} transaction remaining',
                                          style: textSmallBold,
                                        ),
                                        const SizedBox(
                                          height: 8.0,
                                        ),
                                        Text(
                                          '${(limitData.amountOfRemainingTransaction ?? '0.0').toDoubleWithTwoDecimals().toString()} tk out of ${(limitData.totalMaxAmount ?? '0.0').toDoubleWithTwoDecimals().toString()} tk remaining',
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        )
                                      ],
                                    ),
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: DottedSeparator(
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      children: List.generate(
                                          limitDetails.length, (i) {
                                        return limitDetails[i].value.isNotEmpty
                                            ? Wrap(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                          child: Text(
                                                        limitDetails[i].name,
                                                        style: textBody.copyWith(
                                                            color: Theme.of(
                                                                        context)
                                                                    .extension<
                                                                        CustomThemes>()
                                                                    ?.textPrimary ??
                                                                Theme.of(
                                                                        context)
                                                                    .colorScheme
                                                                    .primary),
                                                      )),
                                                      Expanded(
                                                        child: Align(
                                                            alignment: Alignment
                                                                .centerRight,
                                                            child: Text(
                                                              limitDetails[i]
                                                                  .value,
                                                              style:
                                                                  textBodyBold,
                                                            )),
                                                      )
                                                    ],
                                                  ),
                                                  if (i !=
                                                      limitDetails.length - 1)
                                                    Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 8),
                                                      child: CustomDivider(
                                                        dividerColor: Colors
                                                            .grey.shade300,
                                                        horizontalPadding: 0,
                                                      ),
                                                    )
                                                ],
                                              )
                                            : Container();
                                      }),
                                    ),
                                  )
                                ]),
                              );
                            } else {
                              return noDataFoundWidget(
                                  context,
                                  transactionProfileId.isEmpty
                                      ? ''
                                      : 'No limit data found');
                            }
                          },
                          error: (error, stackTrace) {
                            return noDataFoundWidget(
                                context, 'No limit data found');
                          },
                          loading: () => builderLoader(
                              MediaQuery.of(context).size.height,
                              MediaQuery.of(context).size.width))
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onTransactionSelected(String selectedTypeId, selectedTypeName) {
    ref.read(selectedTransactionTypeProfileIdProvider.notifier).state =
        selectedTypeId;

    //Upper Case Segregate
    // String result = text.replaceAllMapped(RegExp(r'(?<!^)([A-Z])'), (Match match) => ' ${match.group(0)}');
  }
}
