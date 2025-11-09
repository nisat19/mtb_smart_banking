import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';

class CardDetailUSD extends ConsumerStatefulWidget {
  const CardDetailUSD({super.key});

  @override
  ConsumerState<CardDetailUSD> createState() => _CardDetailUSDState();
}

class _CardDetailUSDState extends ConsumerState<CardDetailUSD> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(5)),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      cardItemTitle(context, S.of(context).currency_usd,
                          S.of(context).current_info, true),
                      // cardItem(
                      //     S.of(context).available_amount,
                      //     "${S.of(context).currency_usd.toUpperCase()} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).cardUSDDeatil!.availableAmount)}",
                      //     true),
                      cardItem(context,
                          S.of(context).current_outstanding,
                          "${S.of(context).currency_usd.toUpperCase()} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).cardUSDDeatil!.outstandingAmount)}",
                          false),
                      const SizedBox(height: 8),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(5)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  cardItemTitle(context, S.of(context).currency_usd,
                      S.of(context).statement_info, true),
                  cardItem(context,
                      S.of(context).minimum_payment_due,
                      "${S.of(context).currency_usd.toUpperCase()} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).cardUSDDeatil!.minDueAmount)}",
                      true),
                  cardItem(context,
                      S.of(context).statement_outstanding_amount,
                      "${S.of(context).currency_usd.toUpperCase()} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).cardUSDDeatil!.statementOutsandingAmount)}",
                      true),
                  if (ref
                      .read(selectedCardDetailInfo)
                      .cardUSDDeatil!
                      .dueDate!
                      .isNotEmpty)
                    cardItem(context,
                        S.of(context).due_date,
                        ref
                            .read(selectedCardDetailInfo)
                            .cardUSDDeatil!
                            .dueDate!,
                        false),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
