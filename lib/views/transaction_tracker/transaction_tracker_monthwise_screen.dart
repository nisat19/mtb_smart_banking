/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/dom/monthly_transaction_details_response.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/viewmodels/transaction_tracker_viewmodel.dart';
import 'package:tuple/tuple.dart';

final selectedMonth = StateProvider<int>((ref) => 0);
final selectedYear = StateProvider<int>((ref) => 0);
final monthData = StateProvider<MonthlyTransactionDetalisResponseData>((ref) =>
    MonthlyTransactionDetalisResponseData(
        totalAmount: "0",
        averageAmount: "0",
        fT: '0',
        otherBankFT: '0',
        mFS: '0',
        tOPUP: '0',
        ownBankCardPayment: '0',
        otherBankCardPayment: '0',
        fASTFUND: '0',
        fees: '0',
        utility: '0'));

class TransactionTrackerMonthwiseScreen extends ConsumerStatefulWidget {
  const TransactionTrackerMonthwiseScreen({
    super.key,
  });
  @override
  ConsumerState<TransactionTrackerMonthwiseScreen> createState() =>
      _TransactionTrackerMonthwiseScreenState();
}

class _TransactionTrackerMonthwiseScreenState
    extends ConsumerState<TransactionTrackerMonthwiseScreen> {
  int touchedIndex = -1;

  late int currentYear;
  late int currentMonth;

  final Map<int, String> monthKeyValuePairs = {
    1: 'January',
    2: 'February',
    3: 'March',
    4: 'April',
    5: 'May',
    6: 'June',
    7: 'July',
    8: 'August',
    9: 'September',
    10: 'October',
    11: 'November',
    12: 'December',
  };

  @override
  void initState() {
    // Get the current date and time
    DateTime now = DateTime.now();

    // Extract the current year and month
    currentYear = now.year;
    currentMonth = now.month;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final chartDta = ref.watch(monthData);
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
                  context, S.of(context).monthly_transaction_tracker, false),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Card(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.secondary ??
                            Theme.of(context).colorScheme.secondary,
                        //color: Colors.amber,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                                onPressed: () {
                                  if (ref.read(selectedMonth) == 1) {
                                    ref.read(selectedMonth.notifier).state = 12;
                                    ref.read(selectedYear.notifier).state--;
                                  } else {
                                    ref.read(selectedMonth.notifier).state--;
                                  }
                                  getSelectedMonthData(context);
                                },
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                )),
                            Text(
                              '${monthKeyValuePairs[ref.watch(selectedMonth)]} - ${ref.watch(selectedYear)}',
                              style: textBody.copyWith(color: Colors.white),
                            ),
                            IconButton(
                                onPressed: currentMonth ==
                                            ref.read(selectedMonth) &&
                                        currentYear == ref.read(selectedYear)
                                    ? null
                                    : () {
                                        if (ref.read(selectedMonth) == 12) {
                                          ref
                                              .read(selectedMonth.notifier)
                                              .state = 1;
                                          ref
                                              .read(selectedYear.notifier)
                                              .state++;
                                        } else {
                                          ref
                                              .read(selectedMonth.notifier)
                                              .state++;
                                        }

                                        getSelectedMonthData(context);
                                      },
                                icon: Icon(Icons.arrow_forward,
                                    color: (currentMonth ==
                                                ref.read(selectedMonth) &&
                                            currentYear ==
                                                ref.read(selectedYear))
                                        ? Colors.transparent
                                        : Colors.white))
                          ],
                        ),
                      ),
                      AspectRatio(
                        aspectRatio: 1.3,
                        child: PieChart(
                          PieChartData(
                            pieTouchData: PieTouchData(
                              touchCallback:
                                  (FlTouchEvent event, pieTouchResponse) {
                                setState(() {
                                  if (!event.isInterestedForInteractions ||
                                      pieTouchResponse == null ||
                                      pieTouchResponse.touchedSection == null) {
                                    touchedIndex = -1;
                                    return;
                                  }
                                  touchedIndex = pieTouchResponse
                                      .touchedSection!.touchedSectionIndex;
                                });
                              },
                            ),
                            borderData: FlBorderData(
                              show: false,
                            ),
                            sectionsSpace: 0,
                            centerSpaceRadius: 60,
                            sections: showingSections(chartDta),
                          ),
                        ),
                      ),
                      Wrap(
                        children: <Widget>[
                          indicator(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.chartBlue ??
                                Theme.of(context).colorScheme.primary,
                            text: 'Fund Transfer',
                          ),
                          indicator(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.chartGreen ??
                                Theme.of(context).colorScheme.primary,
                            text: 'MFS Transfer',
                          ),
                          indicator(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.chartTeal ??
                                Theme.of(context).colorScheme.primary,
                            text: 'Card Payment',
                          ),
                          indicator(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.chartViolet ??
                                Theme.of(context).colorScheme.primary,
                            text: 'Fast Fund',
                          ),
                          indicator(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.chartYellow ??
                                Theme.of(context).colorScheme.primary,
                            text: 'Mobile Recharge',
                          ),
                          indicator(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.chartOrange ??
                                Theme.of(context).colorScheme.primary,
                            text: 'Utility',
                          ),
                          indicator(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.chartPink ??
                                Theme.of(context).colorScheme.primary,
                            text: 'Fees',
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          children: [
                            monthDetailsItem(
                                chartDta.totalAmount ?? '0',
                                chartDta.fT ?? '0',
                                'Fund Transfer',
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.chartBlue ??
                                    Theme.of(context).colorScheme.primary),
                            monthDetailsItem(
                                chartDta.totalAmount ?? '0',
                                chartDta.mFS ?? '0',
                                'MFS Transfer',
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.chartGreen ??
                                    Theme.of(context).colorScheme.primary),
                            monthDetailsItem(
                                chartDta.totalAmount ?? '0',
                                chartDta.ownBankCardPayment ?? '0',
                                'Card Payment',
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.chartTeal ??
                                    Theme.of(context).colorScheme.primary),
                            monthDetailsItem(
                                chartDta.totalAmount ?? '0',
                                chartDta.fASTFUND ?? '0',
                                'Fast Fund',
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.chartViolet ??
                                    Theme.of(context).colorScheme.primary),
                            monthDetailsItem(
                                chartDta.totalAmount ?? '0',
                                chartDta.tOPUP ?? '0',
                                'Mobile Recharge',
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.chartYellow ??
                                    Theme.of(context).colorScheme.primary),
                            monthDetailsItem(
                                chartDta.totalAmount ?? '0',
                                chartDta.utility ?? '0',
                                'Utility',
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.chartOrange ??
                                    Theme.of(context).colorScheme.primary),
                            monthDetailsItem(
                                chartDta.totalAmount ?? '0',
                                chartDta.fees ?? '0',
                                'Fees',
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.chartPink ??
                                    Theme.of(context).colorScheme.primary),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }

  Future<void> getSelectedMonthData(context) async {
    OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    final monthDataProvider = await ref.read(getMonthlyTranactionData(Tuple2(
            ref.read(selectedMonth).toString(),
            ref.read(selectedYear).toString()))
        .future);

    AppHelper.hideLoader(loader);
    if (monthDataProvider.globalResponse!.isValid!) {
      ref.read(monthData.notifier).state = monthDataProvider.data ??
          MonthlyTransactionDetalisResponseData(
              totalAmount: "0",
              averageAmount: "0",
              fT: '0',
              otherBankFT: '0',
              mFS: '0',
              tOPUP: '0',
              ownBankCardPayment: '0',
              otherBankCardPayment: '0',
              fASTFUND: '0',
              fees: '0',
              utility: '0');
    } else {
      ref.read(monthData.notifier).state =
          MonthlyTransactionDetalisResponseData(
              totalAmount: "0",
              averageAmount: "0",
              fT: '0',
              otherBankFT: '0',
              mFS: '0',
              tOPUP: '0',
              ownBankCardPayment: '0',
              otherBankCardPayment: '0',
              fASTFUND: '0',
              fees: '0',
              utility: '0');
      showCustomSnackBar(
          context, monthDataProvider.globalResponse!.executionMessage!,
          isError: true);
    }
  }

  Card monthDetailsItem(
      String totlaAmount, String value, String title, Color progressColor) {
    var percentageValue = 0.0;
    var percentage = "0";
    if (double.parse(totlaAmount) > 0) {
      percentage = ((double.parse(value) * 100) / double.parse(totlaAmount))
          .toStringAsFixed(2);
      percentageValue = percentage.toDoubleWithTwoDecimals() / 100;
    }

    return Card(
      color: Theme.of(context).extension<CustomThemes>()?.cardBoxPrimary ??
          Theme.of(context)
              .colorScheme
              .primary, //Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 48,
                  width: 48,
                  child: CircularProgressIndicator(
                    strokeWidth: 10,
                    value:
                        percentageValue, // Primary progress value (0.0 to 1.0)
                    valueColor: AlwaysStoppedAnimation<Color>(progressColor),
                    backgroundColor: Theme.of(context).colorScheme.primary,
                  ),
                ),
                Text('$percentage%',
                    style: textBody.copyWith(
                        fontSize: 8,
                        fontWeight: FontWeight.w100,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary)),
              ],
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    double.parse(value).getCurrencyFormatedText(),
                    style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  ),
                  Text(
                    title,
                    style: textSmall.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> showingSections(
      MonthlyTransactionDetalisResponseData chartData) {
    var fTPercentage = "0";
    if (double.parse(chartData.totalAmount ?? '0') > 0) {
      fTPercentage = ((double.parse(chartData.fT ?? '0') * 100) /
              double.parse(chartData.totalAmount ?? '0'))
          .toStringAsFixed(2);
    }
    var mfsPercentage = "0";
    if (double.parse(chartData.totalAmount ?? '0') > 0) {
      mfsPercentage = ((double.parse(chartData.mFS ?? '0') * 100) /
              double.parse(chartData.totalAmount ?? '0'))
          .toStringAsFixed(2);
    }
    var cardPaymentPercentage = "0";
    if (double.parse(chartData.totalAmount ?? '0') > 0) {
      cardPaymentPercentage =
          ((double.parse(chartData.ownBankCardPayment ?? '0') * 100) /
                  double.parse(chartData.totalAmount ?? '0'))
              .toStringAsFixed(2);
    }
    var fastFundPercentage = "0";

    if (double.parse(chartData.totalAmount ?? '0') > 0) {
      fastFundPercentage = ((double.parse(chartData.fASTFUND ?? '0') * 100) /
              double.parse(chartData.totalAmount ?? '0'))
          .toStringAsFixed(2);
    }

    var topUpPercentage = "0";
    if (double.parse(chartData.totalAmount ?? '0') > 0) {
      topUpPercentage = ((double.parse(chartData.tOPUP ?? '0') * 100) /
              double.parse(chartData.totalAmount ?? '0'))
          .toStringAsFixed(2);
    }

    var utilityPercentage = "0";
    if (double.parse(chartData.totalAmount ?? '0') > 0) {
      utilityPercentage = ((double.parse(chartData.utility ?? '0') * 100) /
              double.parse(chartData.totalAmount ?? '0'))
          .toStringAsFixed(2);
    }
    var feesPercentage = "0";
    if (double.parse(chartData.totalAmount ?? '0') > 0) {
      feesPercentage = ((double.parse(chartData.fASTFUND ?? '0') * 100) /
              double.parse(chartData.totalAmount ?? '0'))
          .toStringAsFixed(2);
    }

    return List.generate(7, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 16.0 : 12.0;
      final radius = isTouched ? 60.0 : 50.0;
      const shadows = [Shadow(color: Colors.black, blurRadius: 2)];
      switch (i) {
        case 0:
          return PieChartSectionData(
            color: Theme.of(context).extension<CustomThemes>()?.chartBlue ??
                Theme.of(context).colorScheme.primary,
            value: fTPercentage.toDoubleWithTwoDecimals(),
            title: '$fTPercentage%',
            radius: radius,
            titleStyle: textBody.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                  Theme.of(context).colorScheme.primary,
              shadows: shadows,
            ),
          );
        case 1:
          return PieChartSectionData(
            color: Theme.of(context).extension<CustomThemes>()?.chartGreen ??
                Theme.of(context).colorScheme.primary,
            value: mfsPercentage.toDoubleWithTwoDecimals(),
            title: '$mfsPercentage%',
            radius: radius,
            titleStyle: textBody.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: shadows,
            ),
          );
        case 2:
          return PieChartSectionData(
            color: Theme.of(context).extension<CustomThemes>()?.chartTeal ??
                Theme.of(context).colorScheme.primary,
            value: cardPaymentPercentage.toDoubleWithTwoDecimals(),
            title: '$cardPaymentPercentage%',
            radius: radius,
            titleStyle: textBody.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: shadows,
            ),
          );
        case 3:
          return PieChartSectionData(
            color: Theme.of(context).extension<CustomThemes>()?.chartViolet ??
                Theme.of(context).colorScheme.primary,
            value: fastFundPercentage.toDoubleWithTwoDecimals(),
            title: '$fastFundPercentage%',
            radius: radius,
            titleStyle: textBody.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: shadows,
            ),
          );
        case 4:
          return PieChartSectionData(
            color: Theme.of(context).extension<CustomThemes>()?.chartYellow ??
                Theme.of(context).colorScheme.primary,
            value: topUpPercentage.toDoubleWithTwoDecimals(),
            title: '$topUpPercentage%',
            radius: radius,
            titleStyle: textBody.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: shadows,
            ),
          );
        case 5:
          return PieChartSectionData(
            color: Theme.of(context).extension<CustomThemes>()?.chartOrange ??
                Theme.of(context).colorScheme.primary,
            value: utilityPercentage.toDoubleWithTwoDecimals(),
            title: '$utilityPercentage%',
            radius: radius,
            titleStyle: textBody.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: shadows,
            ),
          );
        case 6:
          return PieChartSectionData(
            color: Theme.of(context).extension<CustomThemes>()?.chartPink ??
                Theme.of(context).colorScheme.primary,
            value: feesPercentage.toDoubleWithTwoDecimals(),
            title: '$utilityPercentage%',
            radius: radius,
            titleStyle: textBody.copyWith(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: shadows,
            ),
          );
        default:
          throw Error();
      }
    });
  }
}

indicator({required Color color, required String text}) {
  return Padding(
    padding: const EdgeInsets.all(4.0),
    child: Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Container(
          height: 12,
          width: 12,
          color: color,
        ),
        const SizedBox(
          width: 4,
        ),
        Text(
          text,
          style: textBody.copyWith(color: color, fontSize: 10),
        )
      ],
    ),
  );
}
