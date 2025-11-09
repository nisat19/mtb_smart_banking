import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/cards/card_list_primary.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final selectedCardSummaryInfo =
    StateProvider<CardSummaryData>((ref) => CardSummaryData());
final selectedCardDetailInfo =
    StateProvider<CreditCardDetailData>((ref) => CreditCardDetailData());
final selectedCardColor = StateProvider<List<Color>>((ref) => []);

class CardListInfo extends ConsumerStatefulWidget {
  const CardListInfo({super.key});

  @override
  ConsumerState<CardListInfo> createState() => _CardListInfoState();
}

class _CardListInfoState extends ConsumerState<CardListInfo>
    with SingleTickerProviderStateMixin, CardFloattingButtonCallback {
  late TabController _tabController;

  late OverlayEntry loader;
  final cardFloatingButtonVisibility = StateProvider((ref) => true);

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      ref.read(tapSelectedIndex.notifier).state = -1;
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final floatingButtonVisibility = ref.watch(cardFloatingButtonVisibility);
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
        floatingActionButton: AnimatedOpacity(
          opacity: floatingButtonVisibility ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: Visibility(
            visible: floatingButtonVisibility,
            child: FloatingActionButton.extended(
              onPressed: () async {
                // await AppHelper.platform.invokeMethod('addNewCard', {'data': ''});

                if (await ConnectionStatusSingleton.getInstance()
                    .checkConnection()) {
                  Navigator.of(context)
                      .pushNamed("/CardAvailable")
                      .then((value) => () {
                            _tabController
                                .animateTo(_tabController.index == 0 ? 0 : 1);
                          });
                } else {
                  showCustomSnackBar(context, S.of(context).no_internet);
                }
              },
              label: const Text("Add Card"),
              backgroundColor: Theme.of(context).colorScheme.primary,
              icon: const Icon(Icons.add),
              elevation: 1,
            ),
          ),
        ),
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).card, false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Card(
                      elevation: 0,
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.bottomNavigationBarColor ??
                          Theme.of(context)
                              .colorScheme
                              .primary, //Colors.grey.shade200,
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TabBar(
                          padding: EdgeInsets.zero,
                          indicatorPadding: EdgeInsets.zero,
                          labelPadding: EdgeInsets.zero,
                          controller: _tabController,
                          tabs: [
                            Tab(
                              height: 30,
                              child: Align(
                                  alignment: Alignment.center,
                                  child: Text(S.of(context).primary)),
                            ),
                            Tab(
                              height: 30,
                              child: Align(
                                  alignment: Alignment.center,
                                  child: Text(S.of(context).supplementary)),
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            CardListTab(
                              cardType: "card_summary",
                              cardFloattingButtonCallback: this,
                            ),
                            CardListTab(
                              cardType: "card_suppli",
                              cardFloattingButtonCallback: this,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  onFloattingButtonVisible(bool isVisible) {
    log('Button Visibility Status : $isVisible');
    ref.read(cardFloatingButtonVisibility.notifier).state = isVisible;
  }
}

mixin CardCallbacks {
  void onItemCall(CardSummaryData data, List<Color> colors);
  void onShowBalance(CardSummaryData data, int index);
}

mixin CardFloattingButtonCallback {
  onFloattingButtonVisible(bool isVisible);
}
