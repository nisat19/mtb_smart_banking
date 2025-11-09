

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class LoanEmiCalculation extends ConsumerStatefulWidget {
  double oneThirdHeight;
  double emiAmount; 
  String openingAmount; 
  double interestPercentage; 
  String maturityAmount;
  String fdrTenorAmt; 
  String interestRate;

  LoanEmiCalculation(
      {super.key,
      required this.oneThirdHeight,
      required this.emiAmount,
      required this.openingAmount,
      required this.interestPercentage,
      required this.maturityAmount,
      required this.fdrTenorAmt,
      required this.interestRate});

  @override
  ConsumerState<LoanEmiCalculation> createState() => _LoanEmiCalculationState();
}

class _LoanEmiCalculationState extends ConsumerState<LoanEmiCalculation> {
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
                                widget.emiAmount,
                                S.of(context).currency_bdt),
                            style: textSmallBold,
                          ),
                          const Text(
                            'Emi Amount',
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
                          Text( S.of(context).interest_rate,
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
                          const Text(
                            'months',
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
