import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CardDetailBasic extends ConsumerStatefulWidget {
  String cardType;
  CardDetailBasic({super.key, required this.cardType});

  @override
  ConsumerState<CardDetailBasic> createState() => _CardDetailBasicState();
}

class _CardDetailBasicState extends ConsumerState<CardDetailBasic> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        color: Theme.of(context).extension<CustomThemes>()?.backgroundColor,
        padding: const EdgeInsets.all(4.0),
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: widget.cardType == "card_suppli"
                      ? [
                          itemInfo(
                              "Card Type",
                              ref.read(selectedCardSummaryInfo).cardType!,
                              true),
                          itemInfo(
                              "Card Number",
                              ref.read(selectedCardSummaryInfo).maskedCard!,
                              true),
                          itemInfo(
                              "Client ID",
                              ref.read(selectedCardSummaryInfo).customerCode!,
                              true),
                          itemInfo(
                              "Card Limit",
                              '${ref.read(selectedCardDetailInfo).currency} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).cardLimitAmount)}',
                              ref.read(selectedCardSummaryInfo).cardType ==
                                  'CREDIT'),
                          itemInfo(
                              "Available Balance",
                              '${ref.read(selectedCardDetailInfo).currency} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).availableAmount)}',
                              ref.read(selectedCardSummaryInfo).cardType ==
                                  'CREDIT'),
                        ]
                      : [
                          itemInfo(
                              "Card Type",
                              ref.read(selectedCardSummaryInfo).cardType!,
                              true),
                          itemInfo(
                              "Card Number",
                              ref.read(selectedCardSummaryInfo).maskedCard ??
                                  "",
                              true),
                          itemInfo(
                              "Client ID",
                              ref.read(selectedCardSummaryInfo).customerCode ??
                                  "",
                              true),
                          if (ref
                              .read(selectedCardSummaryInfo)
                              .accountStatus!
                              .isNotEmpty)
                            itemInfo(
                                "Card Status",
                                ref
                                    .read(selectedCardSummaryInfo)
                                    .accountStatus ?? "",
                                true),
                          if (ref.read(selectedCardSummaryInfo).cardType ==
                              'CREDIT')
                            itemInfo(
                                "Card Limit",
                                '${ref.read(selectedCardDetailInfo).currency} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).cardLimitAmount)}',
                                ref.read(selectedCardSummaryInfo).cardType ==
                                    'CREDIT'),
                          itemInfo(
                              "Available Balance",
                              '${ref.read(selectedCardDetailInfo).currency} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).availableAmount)}',
                              ref.read(selectedCardSummaryInfo).cardType ==
                                  'CREDIT'),
                          if (ref.read(selectedCardSummaryInfo).cardType ==
                              'CREDIT')
                            itemInfo(
                                S.of(context).statement_date,
                                ref
                                    .read(selectedCardDetailInfo)
                                    .cardBDTDetail!
                                    .statementDate!,
                                false)
                        ],
                ),
                const SizedBox(
                  height: 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget itemInfo(String title, String value, bool showDivider) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: Text(
                title,
                style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
              )),
              Expanded(
                  child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        value,
                        style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      ))),
            ],
          ),
          if (showDivider)
            Padding(
              padding: const EdgeInsets.only(top: 16.0, bottom: 4.0),
              child: Divider(
                color: Colors.grey.shade400,
                height: 1,
              ),
            )
        ],
      ),
    );
  }
}
