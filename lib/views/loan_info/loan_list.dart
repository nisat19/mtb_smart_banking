// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/loan_info/loan_request.dart';
import 'package:mtb_smart_banking/views/loan_info/model/loan_model.dart';
import 'package:mtb_smart_banking/views/loan_info/view_model/fund_txn_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class LoanList extends ConsumerStatefulWidget {
  const LoanList({
    super.key,
  });

  @override
  ConsumerState<LoanList> createState() => _LoanListState();
}

class _LoanListState extends ConsumerState<LoanList> {
  late OverlayEntry loader;
  late Future<FundTxnHistory> _futureHistory;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    // final txnHistoryProvider = ref.watch(fundTxnHistoryProvider);
    _futureHistory = ref.watch(viewModelProvider).fetchFundTxnHistory();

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
            extendedAppbar(context, S.of(context).loan_history, false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                // child: txnHistoryProvider.when(data: (data) {
                //   if (data.globalResponse!.isValid! && data.data.isNotEmpty) {
                //     final items = data.data;
                //     return ListView.builder(
                //         itemCount: items.length,
                //         itemBuilder: (context, i) => transactionCard(items[i], true));
                //   } else {
                //     return Center(
                //         child: Image.asset(
                //   "assets/png/item_not_available.png",
                //   height: height,
                // )));
                //   }
                // }, error: (Object error, StackTrace stackTrace) {
                //   return Center(child: Text(S.of(context).failed_load_info));
                // }, loading: () {
                //   return Center(
                //      child: Lottie.asset("assets/json/ic_mtb_loader.json", height: 150.0));
                // }),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppHelper.of(context)
                        .personalInfoList(ref.read(finalMsgStateProvider)),
                    SizedBox(
                      height: minHeight,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(S.of(context).recent_transactions,
                          style: textSemiLarge),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: getTitleDivider(context, 0),
                    ),
                    SizedBox(
                      height: minHeight,
                    ),
                    Expanded(
                      child: FutureBuilder<FundTxnHistory>(
                          future: _futureHistory,
                          builder: (context,
                              AsyncSnapshot<FundTxnHistory> snapshot) {
                            if (snapshot.hasError) {
                              return Center(
                                child: Text(S.of(context).failed_load_info),
                              );
                            } else if (!snapshot.hasData) {
                              return builderLoader(
                                  MediaQuery.of(context).size.height,
                                  MediaQuery.of(context).size.width);
                            } else {
                              FundTxnHistory? data = snapshot.data;
                              if (data != null && data.data.isNotEmpty) {
                                return ListView.builder(
                                    padding: EdgeInsets.zero,
                                    itemCount: data.data.length,
                                    itemBuilder: (context, i) =>
                                        transactionCard(data.data[i], true));
                              } else {
                                return AppHelper.of(context).emptyView();
                              }
                            }
                          }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: Theme.of(context).colorScheme.primary,
          onPressed: () async {
            AppHelper.showLoader(context, loader);
            FundTxnAccountInfo response =
                await ref.read(fundTxnAccountProvider.future);
            AppHelper.hideLoader(loader);

            if (response.globalResponse!.isValid! && response.data != null) {
              ref.read(txnAccountInfoState.notifier).state = response;
              ref.read(loanAmountState.notifier).state = 0;
              Navigator.of(context).pushNamed('/LoanRequest').then((value) {
                Future<FundTxnHistory> data =
                    ref.watch(viewModelProvider).fetchFundTxnHistory();
                setState(() {
                  _futureHistory = data;
                });
              });
            } else {
              AppHelper.handleExecutionFailed(
                  context, response.globalResponse!);
            }
          },
          label: Text(S.of(context).apply_new_loan),
        ),
      ),
    );
  }

  Widget transactionCard(LoanModel item, bool showDivider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.narration!,
                      style: textBody.copyWith(fontSize: 14),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(item.transactionDate!,
                        style: textSmall.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary))
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "${item.currencyName} ${item.transactionType!.toUpperCase() == "DR" ? item.withdrawal! : item.deposit!}",
                      style: textBody.copyWith(
                          fontWeight: FontWeight.w400, fontSize: 14),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Text(
                            item.transactionType == "Cr" ||
                                    item.transactionType == "CR"
                                ? "Deposit"
                                : "Withdraw",
                            style: textSmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: item.transactionType == "Cr" ||
                                        item.transactionType == "CR"
                                    ? Colors.green
                                    : Colors.red)),
                        const SizedBox(
                          width: 4,
                        ),
                        Icon(
                          item.transactionType == "Cr" ||
                                  item.transactionType == "CR"
                              ? FontAwesomeIcons.arrowDownLong
                              : FontAwesomeIcons.arrowUpLong,
                          size: 10,
                          color: item.transactionType == "Cr" ||
                                  item.transactionType == "CR"
                              ? Colors.green
                              : Colors.red,
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
          if (showDivider)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Divider(color: Colors.grey.shade400),
            )
        ],
      ),
    );
  }
}

Widget listItem(BuildContext context, LoanModel item) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.narration!,
                      style: textMedium.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    )
                  ],
                ),
              ),
              Text(
                item.transactionType!.toUpperCase() == "DR"
                    ? item.withdrawal!
                    : item.deposit!,
                style: textFaded.copyWith(fontSize: 12, color: Colors.green),
              ),
            ],
          ),
          SizedBox(
            height: minHeight * 0.5,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    FontAwesomeIcons.sackDollar,
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary.withOpacity(0.8),
                  )),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${item.currencyName} ${AppHelper.formateCurrency(item.transactionType!.toUpperCase() == "DR" ? item.withdrawal! : item.deposit!)}',
                    style: textMedium
                        .copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary)
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Text(
                    item.transactionDate!,
                    style: textFaded,
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
