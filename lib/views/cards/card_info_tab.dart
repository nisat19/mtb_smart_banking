import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/cards/card_common.dart';
import 'package:mtb_smart_banking/views/cards/card_detail.dart';
import 'package:mtb_smart_banking/views/cards/card_detail_info.dart';
import 'package:mtb_smart_banking/views/cards/card_endorsment.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/cards/card_reward_point.dart';
import 'package:mtb_smart_banking/views/cards/card_transactions.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CardInfoTab extends ConsumerStatefulWidget {
  String cardType;
  CardInfoTab({super.key, required this.cardType});

  @override
  ConsumerState<CardInfoTab> createState() => _CardInfoTabState();
}

class _CardInfoTabState extends ConsumerState<CardInfoTab>
    with SingleTickerProviderStateMixin {
  int navCurrentIndex = 0;
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {
        navCurrentIndex = _tabController.index;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
        floatingActionButton: ref.read(selectedCardSummaryInfo).cardType ==
                    'CREDIT' ||
                ref.read(selectedCardSummaryInfo).cardType == 'PREPAID'
            ? FloatingActionButton.extended(
                onPressed: () async {
                  Navigator.of(context).pushNamed("/OwnCardBillPaymentScreen",
                      arguments: ref.read(selectedCardSummaryInfo));
                },
                label: ref.read(selectedCardSummaryInfo).cardType == 'CREDIT'
                    ? const Text("Bill Payment")
                    : const Text("Fund Transfer"),
                backgroundColor: Theme.of(context).colorScheme.primary,
                elevation: 1,
              )
            : null,
        bottomNavigationBar: BottomAppBar(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 60,
          color: Theme.of(context)
                  .extension<CustomThemes>()
                  ?.bottomNavigationBarColor ??
              Theme.of(context).colorScheme.primary,
          shape: const CircularNotchedRectangle(),
          notchMargin: 5,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              bottomTabItem(context, "Details", FontAwesomeIcons.circleInfo,
                  callback: () {
                setState(() {
                  navCurrentIndex = 0;
                });
                _tabController.index = 0;
              }, isActive: navCurrentIndex == 0),
              bottomTabItem(
                context,
                "Transactions",
                FontAwesomeIcons.clock,
                callback: () {
                  setState(() {
                    navCurrentIndex = 1;
                  });
                  _tabController.index = 1;
                },
                isActive: navCurrentIndex == 1,
              ),
              bottomTabItem(context, "Reward Point", FontAwesomeIcons.award,
                  isSVG: true, callback: () {
                setState(() {
                  navCurrentIndex = 2;
                });
                _tabController.index = 2;
              }, isActive: navCurrentIndex == 2),
              bottomTabItem(context, "Endorsement", FontAwesomeIcons.passport,
                  callback: () {
                setState(() {
                  navCurrentIndex = 3;
                });
                _tabController.index = 3;
              }, isActive: navCurrentIndex == 3),
            ],
          ),
        ),
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).card_detail, false,
                titleSpace: 0),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    basicCardInfoView(
                        context,
                        ref.read(selectedCardSummaryInfo),
                        ref.read(selectedCardColor)),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          ref.read(selectedCardSummaryInfo).cardType == 'DEBIT'
                              ? CardDetailBasic(
                                  cardType: widget.cardType,
                                )
                              : CardDetailTab(
                                  cardType: widget.cardType,
                                ),
                          const CardRecentTransactions(),
                          CardRewardPoint(
                            cardSummaryData: ref.read(selectedCardSummaryInfo),
                          ),
                          const CardEndorsment()
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bottomTabItem(BuildContext context, String title, IconData iconData,
      {bool isActive = false, VoidCallback? callback, isSVG = false}) {
    return InkWell(
      onTap: callback,
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            isSVG
                ? SvgPicture.asset(
                    "assets/svg/ic_mreawrds_logo.svg",
                    width: 16,
                    color: isActive
                        ? Theme.of(context)
                                .extension<CustomThemes>()
                                ?.bottomNavigationTextActive ??
                            Colors.white
                        : Theme.of(context)
                                .extension<CustomThemes>()
                                ?.bottomNavigationTextInactive ??
                            Colors.grey,
                  )
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      iconData,
                      color: isActive
                          ? Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextActive ??
                              Colors.white
                          : Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.bottomNavigationTextInactive ??
                              Colors.grey,
                      size: 20,
                    ),
                  ),
            if (isActive)
              Row(
                children: [
                  SizedBox(
                    width: minHeight / 2,
                  ),
                  Text(title,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: textSmall.copyWith(
                          color: isActive
                              ? Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.bottomNavigationTextActive ??
                                  Colors.white
                              : Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.bottomNavigationTextInactive ??
                                  Colors.grey,
                          fontWeight:
                              isActive ? FontWeight.bold : FontWeight.normal)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
