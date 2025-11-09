import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/fdr/fdr_select_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/dps_selection_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class FDRCalculation extends ConsumerStatefulWidget {
  double oneThirdHeight;
  double interestAmount; // = ref.watch(fdrInterestAmount);
  String openingAmount; // = ref.watch(totalFdrOpeningAmount);
  double interestPercentage; // = ref.watch(amountInterestPercentage);
  String maturityAmount; // = ref.watch(fdrMaturityAmount);
  String fdrTenorAmt; // =     ref.watch(fdrTenor);
  String interestRate; // =     ref.watch(fdrTenor);

  FDRCalculation(
      {super.key,
      required this.oneThirdHeight,
      required this.interestAmount,
      required this.openingAmount,
      required this.interestPercentage,
      required this.maturityAmount,
      required this.fdrTenorAmt,
      required this.interestRate});

  @override
  ConsumerState<FDRCalculation> createState() => _FDRCalculationState();
}

class _FDRCalculationState extends ConsumerState<FDRCalculation> {
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height * 0.18;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: double.infinity,
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.redAccent,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppHelper.getCurrencyFormatedText(
                                widget.interestAmount,
                                S.of(context).currency_bdt),
                            style: textSmallBold,
                          ),
                          Text(
                            ref.read(depositBankingType) == 'ICBS'
                                ? S.of(context).total_profit
                                : S.of(context).total_interest,
                            style: textSmallBold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.buttonPrimary ??
                              Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.openingAmount.isNotEmpty
                                ? AppHelper.getCurrencyFormatedText(
                                    double.parse(widget.openingAmount),
                                    S.of(context).currency_bdt)
                                : "",
                            style: textSmallBold,
                          ),
                          Text(
                            S.of(context).deposit_amount,
                            maxLines: 2,
                            style: textSmallBold,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: screenHeight < 150 ? 150 : screenHeight,
                  width: screenHeight < 150 ? 150 : screenHeight,
                  child: CircularProgressIndicator(
                    strokeWidth: 10,
                    value: widget.interestPercentage,
                    valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context)
                            .extension<CustomThemes>()
                            ?.buttonPrimary ??
                        Theme.of(context).colorScheme.primary),
                    backgroundColor: Colors.redAccent,
                  ),
                ),
                const SizedBox(height: 8),
                Column(
                  children: [
                    Text(
                      AppHelper.getCurrencyFormatedText(
                          double.parse(widget.maturityAmount),
                          S.of(context).currency_bdt),
                      style: textSmallBold,
                    ),
                    Text(
                      S.of(context).maturity_amount,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: textSmall.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.cardTwoGrStart,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.interestRate}%',
                            style: textSmallBold,
                          ),
                          Text(
                            ref.read(depositBankingType) == 'ICBS'
                                ? S.of(context).profit_rate
                                : S.of(context).interest_rate,
                            style: textSmallBold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.cardThreeGrStart,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.fdrTenorAmt, style: textSmallBold),
                          Text(
                            S.of(context).tenor,
                            style: textSmallBold,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
