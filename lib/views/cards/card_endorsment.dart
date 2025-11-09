import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/cards/models/card_endorsment.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class CardEndorsment extends ConsumerStatefulWidget {
  const CardEndorsment({super.key});

  @override
  ConsumerState<CardEndorsment> createState() => _CardEndorsmentState();
}

class _CardEndorsmentState extends ConsumerState<CardEndorsment> {
  @override
  Widget build(BuildContext context) {
    final endorsmentProvider = ref.watch(cardEndorsementProvider(Tuple2(
        ref.read(selectedCardSummaryInfo).accountNumber,
        ref.read(selectedCardSummaryInfo).customerCode)));

    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.of(context).card_endorsment,
              style: textMedium.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary)),
          Divider(
            color: Colors.grey.shade200,
          ),
          Expanded(
              child: endorsmentProvider.when(data: (data) {
            if (data != null && data.globalResponse!.isValid!) {
              return endorsmentView(context, data.data!);
            } else {
              return AppHelper.of(context).emptyView();
            }
          }, error: (Object error, StackTrace stackTrace) {
            return Center(child: Text(S.of(context).failed_load_info));
          }, loading: () {
            return Center(
                child: Lottie.asset("assets/json/ic_mtb_loader.json",
                    height: 150.0));
          }))
        ],
      ),
    );
  }

  Widget endorsmentView(BuildContext context, CardEndorsementData data) {
    return SingleChildScrollView(
      child: Column(
        children: [
          cardItem(
              S.of(context).passport_no,
              data.passportNo!.isEmpty
                  ? S.of(context).not_available
                  : data.passportNo!,
              true),
          cardItem(
              S.of(context).endorsement_limit,
              data.endorsmentLimit!.isEmpty
                  ? S.of(context).not_available
                  : AppHelper.formateCurrency(data.endorsmentLimit!),
              true),
          cardItem(
              S.of(context).endorsement_expiry_date,
              data.endorsmentExpiryDate!.isEmpty
                  ? S.of(context).not_available
                  : data.endorsmentExpiryDate!,
              true,
              isDate: true),
          cardItem(
              S.of(context).passport_expiry_date,
              data.passportExpiryDate!.isEmpty
                  ? S.of(context).not_available
                  : data.passportExpiryDate!,
              false,
              isDate: true),
          // cardItem(S.of(context).status, ref
          //                               .read(selectedCardDetailInfo)
          //                               .transactionLimit!
          //                               .international!.transactionStatus!, false),
        ],
      ),
    );
  }

  Widget cardItem(String title, String value, bool hasDivider,
      {bool isDate = false}) {
    var selectedColor =
        Theme.of(context).extension<CustomThemes>()?.textPrimary ??
            Theme.of(context).colorScheme.primary;
    if (isDate && value != S.of(context).not_available) {
      try {
        DateTime dateValue = DateFormat('MMM dd, yyyy', "en_US").parse(value);
        DateTime dateTime = DateTime.now();
        if (dateValue.difference(dateTime).inDays < 0) {
          selectedColor = Colors.red;
        }
      } catch (_) {}
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: textSmall.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(
            height: 5,
          ),
          Text(value, style: textBodyBold.copyWith(color: selectedColor)),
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
