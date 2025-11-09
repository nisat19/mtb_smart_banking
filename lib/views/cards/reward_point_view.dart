import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/dropdown_selector.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/cards/card_common.dart';
import 'package:mtb_smart_banking/views/cards/card_reward_point.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final cardSummaryProvider = StateProvider<CardSummaryData?>((ref) => null);

class RewardPointView extends ConsumerStatefulWidget {
  const RewardPointView({super.key});

  @override
  ConsumerState<RewardPointView> createState() => _RewardPointViewState();
}

class _RewardPointViewState extends ConsumerState<RewardPointView> {
  late OverlayEntry loader;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      ref.read(cardSummaryProvider.notifier).state = null;
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cardsProvider = ref.watch(cardListProvider("STATEMENT_CARD"));
    final cardSummaryState = ref.watch(cardSummaryProvider);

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
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).reward_points, false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: cardsProvider.when(data: (data) {
                  if (data!.data != null && data.data!.isNotEmpty) {
                    List<DropdownMenuItem<CardSummaryData>> items =
                        data.data!.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              e.accountType ?? "",
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            Text(
                              e.maskedCard ?? "",
                              style: textSmallBold,
                            ),
                          ],
                        ),
                      );
                    }).toList();

                    items = [
                      DropdownMenuItem(
                        value: null,
                        child: Text(
                          "Select",
                          style: textSmall.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary),
                        ),
                      ),
                      ...items
                    ];
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Select Card",
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          SizedBox(
                            height: minHeight / 2,
                          ),
                          Container(
                              decoration:
                                  CustomStyle.of(context).getCBoxdecortion(),
                              child: DropdownSelector(
                                  labelText: S.of(context).card_type,
                                  initValue: null,
                                  selectedIndex: cardSummaryState,
                                  items: items,
                                  validator: (input) => input == null
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                  onChanged: (dynamic value) {
                                    ref
                                        .read(cardSummaryProvider.notifier)
                                        .state = value!;
                                  },
                                  selectedItemBuilder: (context) =>
                                      items.map<Widget>((e) {
                                        return Text(e.value != null
                                            ? e.value!.maskedCard!
                                            : "Select");
                                      }).toList())),
                          SizedBox(
                            height: minHeight,
                          ),
                          cardSummaryState != null
                              ? Column(
                                  children: [
                                    basicCardInfoView(
                                      context,
                                      cardSummaryState,
                                      [
                                        Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.listCardPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary,
                                        Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.listCardSecondary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .secondary,
                                      ],
                                    ),
                                    CardRewardPoint(
                                        cardSummaryData: cardSummaryState),
                                  ],
                                )
                              : noDataFoundWidget(
                                  context, "Select card for information")
                        ],
                      ),
                    );
                  } else {
                    return Center(child: Text(S.of(context).not_available));
                  }
                }, error: (Object error, StackTrace stackTrace) {
                  return Text(S.of(context).failed_load_info);
                }, loading: () {
                  return Center(
                      child: Lottie.asset("assets/json/ic_mtb_loader.json",
                          height: 150.0));
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
