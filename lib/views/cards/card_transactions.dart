import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/cards/card_transactions_item.dart';
import 'package:mtb_smart_banking/views/cards/date_selector_modal.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CardRecentTransactions extends StatefulWidget {
  const CardRecentTransactions({super.key});

  @override
  State<CardRecentTransactions> createState() => _CardRecentTransactionsState();
}

class _CardRecentTransactionsState extends State<CardRecentTransactions>
    with SingleTickerProviderStateMixin
    implements DateSelectorCallback {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _tabController.addListener(() {});

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Align(
              alignment: Alignment.centerLeft,
              child: Text("Recent Transactions",
                  style: textMedium.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary))),
        ),
        Card(
          elevation: 0,
          color: Theme.of(context)
              .extension<CustomThemes>()
              ?.bottomNavigationBarColor,
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: TabBar(
              onTap: (value) {
                // if (value == 2) {
                //   showModalBottomSheet(
                //       context: context,
                //       backgroundColor: Colors.white,
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(10.0),
                //       ),
                //       // isDismissible: false,
                //       // enableDrag: false,
                //       isScrollControlled: true,
                //       builder: (context) => DateSelectorModal(
                //             callback: this,
                //           ));
                // }
              },
              padding: EdgeInsets.zero,
              indicatorPadding: EdgeInsets.zero,
              labelPadding: EdgeInsets.zero,
              controller: _tabController,
              tabs: const [
                Tab(
                  height: 30,
                  child:
                      Align(alignment: Alignment.center, child: Text("Online")),
                ),
                Tab(
                  height: 30,
                  child: Align(
                      alignment: Alignment.center, child: Text("Offline")),
                )
              ],

            ),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              CardTransactionsItem(
                transType: "Statement_CardOnline",
              ),
              CardTransactionsItem(
                transType: "Statement_CardOffline",
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void onSubmitDate(String month, String year, DateAction action) {
    log("Action: ${action.name} $month $year");
  }
}
