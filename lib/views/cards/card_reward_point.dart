import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class CardRewardPoint extends ConsumerStatefulWidget {
  CardSummaryData cardSummaryData;
  CardRewardPoint({super.key, required this.cardSummaryData});

  @override
  ConsumerState<CardRewardPoint> createState() => _CardRewardPointState();
}

class _CardRewardPointState extends ConsumerState<CardRewardPoint> {
  @override
  Widget build(BuildContext context) {
    final rewardProvider = ref.watch(cardRewardProvider(Tuple2(
        widget.cardSummaryData.customerCode!,
        widget.cardSummaryData.maskedCard ?? "")));

    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(S.of(context).reward_points,
                style: textMedium.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary)),
            Divider(
              color: Colors.grey.shade400,
            ),
            rewardProvider.when(data: (data) {
              if (data.globalResponse!.isValid!) {
                return Column(
                  children: [
                    cardItem(context, S.of(context).earned_points,
                        "${data.data!.earnedPoints ?? '0'}", true),
                    cardItem(context, S.of(context).bonus_points,
                        "${data.data!.bonusPoints ?? '0'}", true),
                    cardItem(context, S.of(context).redeemed_points,
                        "${data.data!.redeemedPoints ?? '0'}", true),
                    // cardItem(S.of(context).purchased_points,
                    //     "${data.data!.purchasePoints ?? '0'}", true),
                    cardItem(context, S.of(context).expired_points,
                        "${data.data!.expiredPoints ?? '0'}", false),
                    cardItem(context, S.of(context).available_points,
                        "${data.data!.pointBalance ?? '0'}", true),
                  ],
                );
              } else {
                return AppHelper.of(context).emptyView();
              }
            }, error: (Object error, StackTrace stackTrace) {
              return Center(child: Text(S.of(context).failed_load_info));
            }, loading: () {
              return Center(
                  child: Lottie.asset("assets/json/ic_mtb_loader.json",
                      height: 150.0));
            }),
            SizedBox(
              height: minHeight,
            ),
            MiniButton(
              text: "Visit mRewardz online".toUpperCase(),
              isDefault: true,
              radius: 5,
              onPressed: () {
                AppHelper.launchURL(
                    "https://mrewardz.mutualtrustbank.com/Login.aspx");
              },
              height: 50,
            )
          ],
        ),
      ),
    );
  }
}
