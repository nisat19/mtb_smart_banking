/*
 * Created on Mon Jan 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/dom/last_sixmonth_transaction_response.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/dom/monthly_transaction_details_response.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/viewmodels/transaction_tracker_viewmodel.dart';
import 'package:tuple/tuple.dart';

import 'transaction_tracker_monthwise_screen.dart';

class TransactionTrackerScreen extends ConsumerStatefulWidget {
  const TransactionTrackerScreen({super.key});

  @override
  ConsumerState<TransactionTrackerScreen> createState() =>
      _TransactionTrackerScreenState();
}

class _TransactionTrackerScreenState
    extends ConsumerState<TransactionTrackerScreen> {
  final List<MonthWiseGraph> monthWiseData = [];
  @override
  Widget build(BuildContext context) {
    final transactionData = ref.watch(getLastSixMonthTransactionData);
    return transactionData.when(loading: () {
      return Center(
          child: Lottie.asset("assets/json/ic_mtb_loader.json", height: 150.0));
    }, error: (error, stackTrace) {
      return Center(child: Text(S.of(context).failed_load_info));
    }, data: (data) {
      if (data.globalResponse!.isValid!) {
        final transactionData = data.data;
        monthWiseData.clear();
        monthWiseData.addAll(transactionData!.monthWiseGraph ?? []);
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8.0),
                width: double.infinity,
                child: Column(
                  children: [
                    AspectRatio(
                      aspectRatio: 1.70,
                      child: LineChart(
                        mainData(),
                      ),
                    ),
                    SizedBox(
                      height: minHeight,
                    ),
                    Row(
                      children: [
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              transactionData.averageAmount != null &&
                                      transactionData.averageAmount!.isNotEmpty
                                  ? double.parse(transactionData.averageAmount!)
                                      .getCurrencyFormatedText()
                                  : '0',
                              style: textSmallBold.copyWith(fontSize: 13),
                            ),
                            Text(
                              'Avg. Txn Amount',
                              style: textSmall.copyWith(fontSize: 13),
                            )
                          ],
                        )),
                        Expanded(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              (transactionData.timeline ?? '')
                                  .replaceAll('\'', ', ')
                                  .replaceAll("-", " - "),
                              style: textSmallBold.copyWith(fontSize: 13),
                            ),
                            Text(
                              S.of(context).date,
                              style: textSmall.copyWith(fontSize: 13),
                            )
                          ],
                        ))
                      ],
                    ),
                    const Divider(),
                    Row(
                      children: [
                        transactionDetailsListTile('ic_bank_transfer.svg',
                            'Fund Transfer', transactionData.fT ?? '0'),
                        SizedBox(
                          width: minHeight,
                        ),
                        transactionDetailsListTile('icon_mfs.svg',
                            'MFS Transfer', transactionData.mFS ?? '0'),
                      ],
                    ),
                    Row(
                      children: [
                        transactionDetailsListTile(
                            'ic_card_payment.svg',
                            'Card Payment',
                            transactionData.ownBankCardPayment ?? '0'),
                        SizedBox(
                          width: minHeight,
                        ),
                        transactionDetailsListTile('icon_fast_fund.svg',
                            'Fast Fund', transactionData.fASTFUND ?? '0'),
                      ],
                    ),
                    Row(
                      children: [
                        transactionDetailsListTile('ic_mobile_recharge.svg',
                            'Mobile Recharge', transactionData.tOPUP ?? '0'),
                        SizedBox(
                          width: minHeight,
                        ),
                        transactionDetailsListTile('ic_utility.svg',
                            'Utility Payment', transactionData.utility ?? '0'),
                      ],
                    ),
                    Row(
                      children: [
                        transactionDetailsListTile('ic_university_fee.svg',
                            'Fees Payment', transactionData.fees ?? '0'),
                        SizedBox(
                          width: minHeight,
                        ),
                        const Expanded(child: SizedBox())
                      ],
                    )
                  ],
                ),
              ),
              MiniButton(
                onPressed: () {
                  // Get the current date and time
                  DateTime now = DateTime.now();

                  // Extract the current year and month
                  var currentYear = now.year;
                  var currentMonth = now.month;

                  getSelectedMonthDataAndGoNextScreen(
                      context, currentMonth, currentYear);
                },
                text: 'View Month Wise',
              ),
            ],
          ),
        );
      } else {
        return Center(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/png/item_not_available.png"),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(data.globalResponse!.executionMessage!),
            )
          ],
        ));
      }
    });
  }

//Get Next Screen MonthData and Go Next Screen of all Okay
  Future<void> getSelectedMonthDataAndGoNextScreen(
      context, int currentMonth, int currentYear) async {
    OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    final monthDataProvider = await ref.read(getMonthlyTranactionData(
            Tuple2(currentMonth.toString(), currentYear.toString()))
        .future);

    if (monthDataProvider.globalResponse!.isValid!) {
      AppHelper.hideLoader(loader);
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

      ref.read(selectedMonth.notifier).state = currentMonth;
      ref.read(selectedYear.notifier).state = currentYear;
      Navigator.of(context).pushNamed('/TransactionTrackerMonthwiseScreen');
    } else {
      AppHelper.hideLoader(loader);
      showCustomSnackBar(
          context, monthDataProvider.globalResponse!.executionMessage!,
          isError: true);
    }
  }

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    List<MonthWiseGraph> monthData = monthWiseData;
    Widget text;
    if (monthData.isEmpty) {
      text = Text('', style: textSmall.copyWith(fontSize: 10));
    } else {
      text = Text(
          '${monthData[value.toInt()].monthName}-${monthData[value.toInt()].year!.substring(2, 4)}',
          style: textSmall.copyWith(fontSize: 10));
    }

    return SideTitleWidget(
      meta: meta,
      child: text,
    );
  }

  int getDiff() {
    double minValue = 0.0;
    double maxValue = 0.0;
    if (monthWiseData.isNotEmpty) {
      minValue = double.parse(monthWiseData[0].totalAmount ?? '0.0');
      maxValue = double.parse(monthWiseData[0].totalAmount ?? '0.0');
      for (MonthWiseGraph item in monthWiseData) {
        if (double.parse(item.totalAmount ?? '0.0') > maxValue) {
          maxValue = double.parse(item.totalAmount ?? '0.0');
        }
        if (double.parse(item.totalAmount ?? '0.0') < minValue) {
          minValue = double.parse(item.totalAmount ?? '0.0');
        }
      }
    }
    // int value = (maxValue.ceil() / 100).ceil() * 100;
    return maxValue.ceil();
  }

  double convertToRange(double value, double minOrig, double maxOrig,
      double minNew, double maxNew) {
    return ((value - minOrig) / (maxOrig - minOrig)) * (maxNew - minNew) +
        minNew;
  }

  LineChartData mainData() {
    List<Color> gradientColors = [
      Theme.of(context).extension<CustomThemes>()?.dashboardIcon ??
          Theme.of(context).colorScheme.primary,
      Theme.of(context).extension<CustomThemes>()?.dashboardIcon ??
          Theme.of(context).colorScheme.primary,
    ];

    int maxValue = getDiff();
    List<FlSpot> flData = [];
    for (int i = 0; i < monthWiseData.length; i++) {
      double value = double.parse(monthWiseData[i].totalAmount ?? '0');
      flData.add(FlSpot(double.parse('$i'), value));
    }

    return LineChartData(
      lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
              fitInsideHorizontally: true,
              fitInsideVertically: true,
              getTooltipItems: (touchedSpots) {
                return touchedSpots
                    .map((e) => LineTooltipItem(
                        double.parse(e.y.toString()).getCurrencyFormatedText(),
                        textBody.copyWith(
                          color: Colors.white, // Set font color
                          fontWeight: FontWeight.bold,
                        )))
                    .toList();
              },
              tooltipBorder:
                  BorderSide(color: Theme.of(context).colorScheme.primary))),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: true,
        drawHorizontalLine: true,
        horizontalInterval: maxValue >= 4 ? maxValue / 4 : 1,
        verticalInterval: 1,
        getDrawingHorizontalLine: (value) {
          return const FlLine(
            color: Colors.grey,
            strokeWidth: 1,
          );
        },
        getDrawingVerticalLine: (value) {
          return const FlLine(
            color: Colors.grey,
            strokeWidth: 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 40,
            interval: 1,
            getTitlesWidget: bottomTitleWidgets,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: maxValue >= 4 ? maxValue / 4 : 1,
            getTitlesWidget: (value, _) {
              return Text(
                '${(value / 1000).ceil()} k',
                style: textSmall.copyWith(fontSize: 10),
              );
            },
            reservedSize: 40,
          ),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border.all(color: AppColor.gray),
      ),
      minX: 0,
      maxX: 5,
      minY: 0,
      maxY: maxValue > 0 ? double.parse(maxValue.toString()) : 0,
      lineBarsData: [
        LineChartBarData(
          spots: flData,
          isCurved: false,
          gradient: LinearGradient(
            colors: gradientColors,
          ),
          barWidth: 2,
          isStrokeCapRound: true,
          dotData: const FlDotData(
            show: true,
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: gradientColors
                  .map((color) => color.withOpacity(0.3))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }

  Expanded transactionDetailsListTile(
      String iconName, String tileTitle, String tileValue) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 36,
              width: 36,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.dashboardIcon ??
                      Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(8)),
              child: SvgPicture.asset(
                "assets/svg/transaction_tracker/$iconName",
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.graphIconColor ??
                    Theme.of(context).colorScheme.primary,
              ),
            ),
            SizedBox(
              width: minHeight / 2,
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tileValue.isNotEmpty
                        ? double.parse(tileValue).getCurrencyFormatedText()
                        : "0",
                    style: textBody.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  ),
                  Text(tileTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
