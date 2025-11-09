import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CardDetailLimit extends ConsumerStatefulWidget {
  const CardDetailLimit({super.key});

  @override
  ConsumerState<CardDetailLimit> createState() => _CardDetailLimitState();
}

class _CardDetailLimitState extends ConsumerState<CardDetailLimit> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(5)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  cardItemTitle(
                      context, S.of(context).internation_transaction, "", true),
                  // Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       Text(
                  //         S.of(context).status,
                  //         style: textBody.copyWith(fontSize: 14),
                  //       ),
                  //       Icon(
                  // ref
                  //             .read(selectedCardDetailInfo)
                  //             .transactionLimit!
                  //             .international!
                  //             .transactionStatus!
                  //             .isEmpty ||
                  //         ref
                  //                 .read(selectedCardDetailInfo)
                  //                 .transactionLimit!
                  //                 .international!
                  //                 .transactionStatus ==
                  //             "OFF"
                  //             ? FontAwesomeIcons.solidCircleXmark
                  //             : FontAwesomeIcons.solidCircleCheck,
                  //         color: ref
                  //                     .read(selectedCardDetailInfo)
                  //                     .transactionLimit!
                  //                     .international!
                  //                     .transactionStatus!
                  //                     .isEmpty ||
                  //                 ref
                  //                         .read(selectedCardDetailInfo)
                  //                         .transactionLimit!
                  //                         .international!
                  //                         .transactionStatus ==
                  //                     "OFF"
                  //             ? Colors.red
                  //             : Theme.of(context).colorScheme.primary,
                  //       )
                  //     ],
                  //   ),
                  // ),

                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  //   child: Divider(
                  //     color: Colors.grey.shade300,
                  //   ),
                  // ),
                  // Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       Text(
                  //         S.of(context).foreign_c_com,
                  //         style: textBody.copyWith(fontSize: 14),
                  //       ),
                  //       Icon(
                  //         ref
                  //                     .read(selectedCardDetailInfo)
                  //                     .transactionLimit!
                  //                     .international!
                  //                     .ecommerceStatus!
                  //                     .isEmpty ||
                  //                 ref
                  //                         .read(selectedCardDetailInfo)
                  //                         .transactionLimit!
                  //                         .international!
                  //                         .ecommerceStatus ==
                  //                     "OFF"
                  //             ? FontAwesomeIcons.solidCircleXmark
                  //             : FontAwesomeIcons.solidCircleCheck,
                  //         color: ref
                  //                     .read(selectedCardDetailInfo)
                  //                     .transactionLimit!
                  //                     .international!
                  //                     .ecommerceStatus!
                  //                     .isEmpty ||
                  //                 ref
                  //                         .read(selectedCardDetailInfo)
                  //                         .transactionLimit!
                  //                         .international!
                  //                         .ecommerceStatus ==
                  //                     "OFF"
                  //             ? Colors.red
                  //             : Theme.of(context).colorScheme.primary,
                  //       )
                  //     ],
                  //   ),
                  // ),
                  cardItem(
                      S.of(context).status,
                      ref
                                  .read(selectedCardDetailInfo)
                                  .transactionLimit!
                                  .international!
                                  .transactionStatus!
                                  .isEmpty ||
                              ref
                                      .read(selectedCardDetailInfo)
                                      .transactionLimit!
                                      .international!
                                      .transactionStatus ==
                                  "OFF"
                          ? "Inactive"
                          : "Active",
                      "",
                      true),
                  cardItem(
                      S.of(context).foreign_c_com,
                      ref
                                  .read(selectedCardDetailInfo)
                                  .transactionLimit!
                                  .international!
                                  .ecommerceStatus!
                                  .isEmpty ||
                              ref
                                      .read(selectedCardDetailInfo)
                                      .transactionLimit!
                                      .international!
                                      .ecommerceStatus ==
                                  "OFF"
                          ? "Inactive"
                          : "Active",
                      "",
                      true),
                  cardItem(
                      S.of(context).contactless,
                      ref
                                  .read(selectedCardDetailInfo)
                                  .transactionLimit!
                                  .international!
                                  .contactlessStatus!
                                  .isEmpty ||
                              ref
                                      .read(selectedCardDetailInfo)
                                      .transactionLimit!
                                      .international!
                                      .contactlessStatus ==
                                  "OFF"
                          ? "Inactive"
                          : "Active",
                      "",
                      false),
                  if (!(ref
                          .read(selectedCardDetailInfo)
                          .transactionLimit!
                          .international!
                          .ecommerceStatus!
                          .isEmpty ||
                      ref
                              .read(selectedCardDetailInfo)
                              .transactionLimit!
                              .international!
                              .ecommerceStatus ==
                          "OFF"))
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Divider(
                            color: Colors.grey.shade300,
                          ),
                        ),
                        cardItem(
                            S.of(context).travel_quota,
                            "Current ${ref.read(selectedCardDetailInfo).transactionLimit!.international!.tQCurrent}",
                            "Max ${ref.read(selectedCardDetailInfo).transactionLimit!.international!.tQMax}",
                            true),
                        cardItem(
                            S.of(context).no_e_com_transaction,
                            "Current ${ref.read(selectedCardDetailInfo).transactionLimit!.international!.dailyNoOfTxnCurrent}",
                            "Max ${ref.read(selectedCardDetailInfo).transactionLimit!.international!.dailyNoOfTxnMax}",
                            true),
                        cardItem(
                            S.of(context).amount_e_com_transaction,
                            "Current \$${ref.read(selectedCardDetailInfo).transactionLimit!.international!.dailyTxnAmountCurrent}",
                            "Max \$${ref.read(selectedCardDetailInfo).transactionLimit!.international!.dailyTxnAmountMax}",
                            true),
                        cardItem(
                            S.of(context).note,
                            ref
                                .read(selectedCardDetailInfo)
                                .transactionLimit!
                                .international!
                                .note!,
                            "",
                            false),
                      ],
                    ),
                  const SizedBox(
                    height: 8,
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(5)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  cardItemTitle(
                      context, S.of(context).pos_transaction, "", true),
                  cardItem(
                      S.of(context).no_pos_transaction,
                      "Current ${ref.read(selectedCardDetailInfo).transactionLimit!.pos!.dailyNoOfTxnCurrent}",
                      "Max ${ref.read(selectedCardDetailInfo).transactionLimit!.pos!.dailyNoOfTxnMax}",
                      true),
                  cardItem(
                      S.of(context).amount_pos_transaction,
                      "Current \$${ref.read(selectedCardDetailInfo).transactionLimit!.pos!.perTxnAmountCurrent}",
                      "Max \$${ref.read(selectedCardDetailInfo).transactionLimit!.pos!.perTxnAmountMax}",
                      ref
                          .read(selectedCardDetailInfo)
                          .transactionLimit!
                          .pos!
                          .note!
                          .isNotEmpty),
                  // cardItem(
                  //     S.of(context).amount_e_com_per_transaction,
                  //     "Current ${S.of(context).currency_bdt.toUpperCase()} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).transactionLimit!.pos!.perTxnAmountCurrent)}",
                  //     "Max ${S.of(context).currency_bdt.toUpperCase()} ${AppHelper.formateCurrency(ref.read(selectedCardDetailInfo).transactionLimit!.pos!.perTxnAmountMax)}",
                  //     true),
                  cardItem(
                      S.of(context).note,
                      ref
                          .read(selectedCardDetailInfo)
                          .transactionLimit!
                          .pos!
                          .note!,
                      "",
                      false),

                  const SizedBox(
                    height: 64,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget cardItemTitle(context, String title, String value, bool isRounded) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.8),
          borderRadius: BorderRadius.only(
              topLeft: isRounded
                  ? const Radius.circular(5)
                  : const Radius.circular(0),
              topRight: isRounded
                  ? const Radius.circular(5)
                  : const Radius.circular(0))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: textBodyBold.copyWith(
                  fontWeight: FontWeight.bold, color: Colors.white)),
          Text(
            value,
            style: textSmall.copyWith(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget cardItem(String title, String value, String value2, bool hasDivider) {
    if (value.isEmpty && value2.isEmpty) {
      return Container();
    } else {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: textSmall.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
),
                              ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (value.isNotEmpty)
                  Flexible(
                    child: Text(value, style: textBodyBold),
                  ),
                if (value2.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child:
                        Text(value2, style: textMedium.copyWith(fontSize: 14)),
                  ),
              ],
            ),
            if (hasDivider)
              Wrap(
                children: [
                  const SizedBox(
                    height: 8,
                  ),
                  Divider(
                    color: Colors.grey.shade300,
                  )
                ],
              ),
          ],
        ),
      );
    }
  }
}
