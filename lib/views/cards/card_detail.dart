import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/cards/card_detail_bdt.dart';
import 'package:mtb_smart_banking/views/cards/card_detail_info.dart';
import 'package:mtb_smart_banking/views/cards/card_detail_limit.dart';
import 'package:mtb_smart_banking/views/cards/card_detail_usd.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CardDetailTab extends ConsumerStatefulWidget {
  String cardType;
  CardDetailTab({super.key, required this.cardType});

  @override
  ConsumerState<CardDetailTab> createState() => _CardDetailTabState();
}

class _CardDetailTabState extends ConsumerState<CardDetailTab>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(
        length: widget.cardType == 'card_suppli'
            ? 2
            : ref.read(selectedCardSummaryInfo).cardType == 'CREDIT'
                ? 4
                : 2,
        vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          elevation: 0,
          color: Theme.of(context)
                  .extension<CustomThemes>()
                  ?.bottomNavigationBarColor ??
              Theme.of(context).colorScheme.primary,
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: TabBar(
              padding: EdgeInsets.zero,
              indicatorPadding: EdgeInsets.zero,
              labelPadding: EdgeInsets.zero,
              controller: _tabController,
              tabs: widget.cardType == 'card_suppli'
                  ? [
                      const Tab(
                        height: 30,
                        child: Align(
                            alignment: Alignment.center,
                            child: Text("Basic Info")),
                      ),
                      const Tab(
                        height: 30,
                        child: Align(
                            alignment: Alignment.center, child: Text("Limit")),
                      ),
                    ]
                  : ref.read(selectedCardSummaryInfo).cardType == 'CREDIT'
                      ? [
                          const Tab(
                            height: 30,
                            child: Align(
                                alignment: Alignment.center,
                                child: Text("Basic Info")),
                          ),
                          Tab(
                            height: 30,
                            child: Align(
                                alignment: Alignment.center,
                                child: Text(
                                    S.of(context).currency_bdt.toUpperCase())),
                          ),
                          Tab(
                            height: 30,
                            child: Align(
                                alignment: Alignment.center,
                                child: Text(
                                    S.of(context).currency_usd.toUpperCase())),
                          ),
                          const Tab(
                            height: 30,
                            child: Align(
                                alignment: Alignment.center,
                                child: Text("Limit")),
                          ),
                        ]
                      : [
                          const Tab(
                            height: 30,
                            child: Align(
                                alignment: Alignment.center,
                                child: Text("Basic Info")),
                          ),
                          const Tab(
                            height: 30,
                            child: Align(
                                alignment: Alignment.center,
                                child: Text("Limit")),
                          ),
                        ],
            ),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: widget.cardType == 'card_suppli'
                ? [
                    CardDetailBasic(cardType: widget.cardType),
                    const CardDetailLimit()
                  ]
                : ref.read(selectedCardSummaryInfo).cardType == 'CREDIT'
                    ? [
                        CardDetailBasic(
                          cardType: widget.cardType,
                        ),
                        const CardDetailBDT(),
                        const CardDetailUSD(),
                        const CardDetailLimit()
                      ]
                    : [
                        CardDetailBasic(cardType: widget.cardType),
                        const CardDetailLimit()
                      ],
          ),
        ),
      ],
    );
  }

  Widget cardItem(String image, String title, Function()? action) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: InkWell(
          onTap: action,
          child: Container(
            padding: const EdgeInsets.all(4.0),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: Colors.grey.shade400)),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    image,
                  ),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: textSmall.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary,
                        fontSize: 10),
                  )
                ]),
          ),
        ),
      ),
    );
  }
}
