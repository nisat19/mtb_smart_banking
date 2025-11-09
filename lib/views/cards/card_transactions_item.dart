import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CardTransactionsItem extends ConsumerStatefulWidget {
  String transType;
  CardTransactionsItem({super.key, required this.transType});

  @override
  ConsumerState<CardTransactionsItem> createState() =>
      _CardTransactionsItemState();
}

class _CardTransactionsItemState extends ConsumerState<CardTransactionsItem> {
  @override
  Widget build(BuildContext context) {
    final cardProvider = ref.watch(cardStatementProvider(widget.transType));
    return cardProvider.when(data: (data) {
      if (data != null && data.globalResponse!.isValid!) {
        final dataValue = data.data!;
        List<Widget> items = dataValue.map((e) {
          var index = dataValue.indexOf(e);
          return transactionCard(e, index != (dataValue.length - 1));
        }).toList();
        return SingleChildScrollView(child: Column(children: items));
      } else {
        return AppHelper.of(context).emptyView();
      }
    }, error: (Object error, StackTrace stackTrace) {
      return Center(child: Text(S.of(context).failed_load_info));
    }, loading: () {
      return Center(
          child: Lottie.asset("assets/json/ic_mtb_loader.json", height: 150.0));
    });
  }

  Widget transactionCard(CardStatData data, bool showDivider) {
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
                      data.description!,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(data.transactionDate!,
                        style: textSmall.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary))
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "${data.currency} ${data.amount != null && data.amount!.isNotEmpty ? double.parse(data.amount!).formatWithCommasAndTwoDecimals() : "0"}",
                      style: textBodyBold,
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Text(
                            data.transactionType == "Cr" ||
                                    data.transactionType == "CR"
                                ? "Deposit"
                                : "Withdraw",
                            style: textSmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: data.transactionType == "Cr" ||
                                        data.transactionType == "CR"
                                    ? Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.primaryAltarColor ??
                                        Colors.green
                                    : Colors.red)),
                        const SizedBox(
                          width: 4,
                        ),
                        Icon(
                          data.transactionType == "Cr" ||
                                  data.transactionType == "CR"
                              ? FontAwesomeIcons.arrowDownLong
                              : FontAwesomeIcons.arrowUpLong,
                          size: 10,
                          color: data.transactionType == "Cr" ||
                                  data.transactionType == "CR"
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
