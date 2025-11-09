import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';

class CardDetailBDT extends ConsumerStatefulWidget {
  const CardDetailBDT({super.key});

  @override
  ConsumerState<CardDetailBDT> createState() => _CardDetailBDTState();
}

class _CardDetailBDTState extends ConsumerState<CardDetailBDT> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          children: [
            Container(
             // color: Colors.transparent,
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(5)),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      cardItemTitle(context, S.of(context).currency_bdt,
                          S.of(context).current_info, true),
                      cardItem(context,
                          S.of(context).current_outstanding,
                          "${S.of(context).currency_bdt.toUpperCase()} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).cardBDTDetail!.outstandingAmount)}",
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
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      cardItemTitle(context, S.of(context).currency_bdt,
                          S.of(context).statement_info, true),
                      cardItem(context,
                          S.of(context).minimum_payment_due,
                          "${S.of(context).currency_bdt.toUpperCase()} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).cardBDTDetail!.minDueAmount)}",
                          true),
                      cardItem( context,
                          S.of(context).statement_outstanding_amount,
                          "${S.of(context).currency_bdt.toUpperCase()} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).cardBDTDetail!.statementOutsandingAmount)}",
                          true),
                      cardItem(context,
                          S.of(context).due_date,
                          ref
                                  .read(selectedCardDetailInfo)
                                  .cardBDTDetail!
                                  .dueDate!
                                  .isNotEmpty
                              ? ref
                                  .read(selectedCardDetailInfo)
                                  .cardBDTDetail!
                                  .dueDate!
                              : '-',
                          false),
                      const SizedBox(height: 8),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
