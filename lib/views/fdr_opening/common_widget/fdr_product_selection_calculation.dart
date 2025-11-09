// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/views/loan/commons/loan_commons.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_product_info.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_request_dom.dart';
import 'package:mtb_smart_banking/views/loan/viewmodels/loan_fdr_dps_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

//ignore: must_be_immutable
class FdrDpsLoanCalculatorScreen extends ConsumerWidget
    implements SourceAccountComboWithBottomSheetCallback {
  late Tuple3<String, double, String> selectedLoanData;

  late String selectedAccType;
  late double totalLoanAmount;
  late String selectedAccList;

  FdrDpsLoanCalculatorScreen({
    super.key,
    required this.selectedLoanData,
  });

  late String productName;
  late int tenorMin;
  late int tenorMax;
  late int interestRate;
  late WidgetRef contextRef;

  final linkedDebitCreditAcc = StateProvider((ref) => '');
  final selectedTenor = StateProvider((ref) => 1.0);
  final selectedLoanAmount = StateProvider((ref) => 0.0);

  final loanAmount = StateProvider((ref) => 0.0);
  final interestAmount = StateProvider((ref) => 0.0);
  final totalPayAmount = StateProvider((ref) => 0.0);
  final emiSize = StateProvider((ref) => 0.0);

  final loanAmountTotalPayPercentage = StateProvider((ref) => 0.0);

  void calCulateLoanDetails(WidgetRef ref) {
    final loanBalance = ref.read(selectedLoanAmount);
    final tenor = ref.read(selectedTenor);

    double monthlyInterestRate = interestRate / (12 * 100);
    int numberOfPayments = tenor.toInt() * 12;

    double emi = (loanBalance * monthlyInterestRate) /
        (1 - (pow(1 + monthlyInterestRate, -numberOfPayments)));

    double totalPayment = emi * numberOfPayments;
    double totalInterest = totalPayment - loanBalance;

    double loanPercentage = 0;
    if (loanBalance != 0 || loanBalance > 0) {
      loanPercentage = ((loanBalance * 100) / totalPayment) / 100;
    }

    ref.read(loanAmount.notifier).state = loanBalance;
    ref.read(interestAmount.notifier).state = totalInterest;
    ref.read(totalPayAmount.notifier).state = totalPayment;
    ref.read(emiSize.notifier).state = emi;
    ref.read(loanAmountTotalPayPercentage.notifier).state = loanPercentage;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    contextRef = ref;
    selectedAccType = selectedLoanData.item1;
    totalLoanAmount = (90 * selectedLoanData.item2) / 100;
    selectedAccList = selectedLoanData.item3;

    double screenHeight = MediaQuery.of(context).size.height;
    double oneThirdHeight = screenHeight / 4;

    final loanProductInfo =
        ref.watch(getLoanProductInfoProvider(selectedAccType));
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
              extendedAppbar(
                  context, S.of(context).loan_againts_fdr_dps, false),
              Expanded(
                child: loanProductInfo.when(data: (data) {
                  if (data.data != null && data.data!.isNotEmpty) {
                    LoanProductInfoResponseData productData = data.data![0];
                    productName = productData.productName ?? '';
                    tenorMin = productData.tenureMin ?? 0;
                    tenorMax = productData.tenureMax ?? 0;
                    interestRate = productData.interestRate ?? 0;
                    return Column(
                      children: [
                        Expanded(
                            child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: double.infinity,
                                height: oneThirdHeight,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: AppColor.lightGray, width: 1)),
                                child: Stack(
                                  children: [
                                    // Top Left
                                    Positioned(
                                      top: 0,
                                      left: 0,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 16,
                                              height: 16,
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  ref
                                                      .watch(loanAmount)
                                                      .getCurrencyFormatedText(),
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  S.of(context).total_amount,
                                                  style: textBody.copyWith(
                                                      color: AppColor.gray,
                                                      fontSize: 12),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    //? Top Right
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 16,
                                              height: 16,
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.redAccent),
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  ref
                                                      .watch(interestAmount)
                                                      .getCurrencyFormatedText(),
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  S.of(context).total_interest,
                                                  style: textBody.copyWith(
                                                      color: AppColor.gray,
                                                      fontSize: 12),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    // Bottom Left
                                    Positioned(
                                      bottom: 0,
                                      left: 0,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 16,
                                              height: 16,
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color:
                                                      AppColor.cardTwoGrStart),
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  '${interestRate.toDouble().getCurrencyFormatedText()}%',
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  S.of(context).interest_rate,
                                                  style: textBody.copyWith(
                                                      color: AppColor.gray,
                                                      fontSize: 12),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    // Bottom Right
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 16,
                                              height: 16,
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: AppColor
                                                      .cardThreeGrStart),
                                            ),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  ref
                                                      .watch(emiSize)
                                                      .getCurrencyFormatedText(),
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  S.of(context).emi_size,
                                                  style: textBody.copyWith(
                                                      color: AppColor.gray,
                                                      fontSize: 12),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    // Center
                                    Positioned.fill(
                                      child: Center(
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            SizedBox(
                                              height: 140,
                                              width: 140,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 12,
                                                value: ref.watch(
                                                    loanAmountTotalPayPercentage), // Primary progress value (0.0 to 1.0)
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                            Color>(
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                                backgroundColor:
                                                    Colors.redAccent,
                                              ),
                                            ),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Text(
                                                    ref
                                                        .watch(totalPayAmount)
                                                        .getCurrencyFormatedText(),
                                                    style: textBody.copyWith(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary)),
                                                Text(
                                                  S.of(context).total_pay,
                                                  style: textBody.copyWith(
                                                      color: AppColor.gray,
                                                      fontSize: 12),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              Text(S.of(context).loan_amount),
                              Slider(
                                value: ref.watch(selectedLoanAmount),
                                min: 0.0,
                                max: totalLoanAmount,
                                divisions: totalLoanAmount ~/ 500,
                                activeColor: Theme.of(context)
                                    .colorScheme
                                    .primary, // Number of intervals
                                onChanged: (newValue) {
                                  ref.read(selectedLoanAmount.notifier).state =
                                      newValue;

                                  calCulateLoanDetails(ref);
                                },
                              ),
                              Text(
                                  'Loan amount : ${ref.watch(selectedLoanAmount).getCurrencyFormatedText()}'),
                              CustomDivider(
                                dividerColor: Colors.grey.shade300,
                                horizontalPadding: 0,
                                verticalPadding: 16,
                              ),
                              Text(S.of(context).tenor),
                              Slider(
                                value: ref.watch(selectedTenor),
                                min: tenorMin.toDouble(),
                                max: tenorMax.toDouble(),
                                divisions: tenorMax - 1,
                                activeColor: Theme.of(context)
                                    .colorScheme
                                    .primary, // Number of intervals
                                onChanged: (newValue) {
                                  ref.read(selectedTenor.notifier).state =
                                      newValue;
                                  calCulateLoanDetails(ref);
                                },
                              ),
                              Text(
                                  'Selected Tenor : ${ref.watch(selectedTenor).toInt()} years'),
                              const SizedBox(
                                height: 16,
                              ),
                              SourceAccountComboWithBottomSheet(
                                callback: this,
                              ),
                            ],
                          ),
                        )),
                        CustomButton(
                          onPressed: ref.watch(linkedDebitCreditAcc).isEmpty
                              ? null
                              : () {
                                  int tenorInMonth =
                                      ref.read(selectedTenor).toInt() * 12;

                                  LoanRequestData loanRequestData =
                                      LoanRequestData(
                                          productType: selectedAccType,
                                          loanAmount:
                                              ref.read(loanAmount).toString(),
                                          noOfInstallment: tenorInMonth,
                                          tenure:
                                              ref.read(selectedTenor).toInt(),
                                          installmentAmount:
                                              ref.read(emiSize).toString(),
                                          fundingAccounts: selectedAccList,
                                          linkedAccount:
                                              ref.read(linkedDebitCreditAcc),
                                          interestRate: interestRate.toString(),
                                          emi: ref.read(emiSize).toString(),
                                          totalPay: ref
                                              .read(totalPayAmount)
                                              .toString());

                                  Navigator.of(context).pushNamed(
                                      '/LoanFdrDpsSummeryScreen',
                                      arguments: loanRequestData);
                                },
                          text: S.of(context).next,
                        ),
                      ],
                    );
                  } else {
                    return noDataFoundWidget(
                        context, data.globalResponse!.executionMessage!);
                  }
                }, error: (error, stackTrace) {
                  return noDataFoundWidget(context, "No loan Data found");
                }, loading: () {
                  return Center(
                      child: Lottie.asset("assets/json/ic_mtb_loader.json",
                          height: 150.0));
                }),
              ),
            ],
          )),
    );
  }

  @override
  void onSourceAccountSelection(String accountNo) {
    contextRef.read(linkedDebitCreditAcc.notifier).state = accountNo.trim();
  }
}
