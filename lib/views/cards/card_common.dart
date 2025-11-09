import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/gradient_text.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

Widget basicCardInfoView(
    BuildContext context, CardSummaryData data, List<Color> colors) {
  return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: colors),
              borderRadius: const BorderRadius.all(Radius.circular(
                  5))), // Adds a gradient background and rounded corners to the container
          child: IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: GradientText(
                          data.accountType ?? '',
                          gradient: LinearGradient(colors: [
                            Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.neoBasePrimary ??
                                Theme.of(context).colorScheme.primary,
                            Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.neoBaseSecondary ??
                                Theme.of(context).colorScheme.primary,
                          ]),
                          style: textBodyBold,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Text(data.maskedCard ?? "",
                          style: textBody.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.listCardTextPrimary ??
                                  Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(data.accountName!.toUpperCase(),
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (data.cardVendor != null && data.cardVendor!.isNotEmpty)
                      AppHelper.getOrgIcon(context, data.cardVendor!,
                          iconHeight: 35),
                    Text(data.cardType!,
                        style: textBody.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary,
                            letterSpacing: 0.5))
                  ],
                )
              ],
            ),
          )));
}
