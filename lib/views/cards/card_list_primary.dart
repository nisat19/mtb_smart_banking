/*
 * Updateed by Md Arifur Rahaman
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/gradient_text.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/card_balance_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

final tapAvailableBalance = StateProvider<String>((ref) => '');
final tapSelectedIndex = StateProvider<int>((ref) => -1);
final tapShowBalance = StateProvider<bool>((ref) => false);

// ignore: must_be_immutable
class CardListTab extends ConsumerStatefulWidget {
  String cardType;
  CardFloattingButtonCallback cardFloattingButtonCallback;
  CardListTab(
      {super.key,
      required this.cardType,
      required this.cardFloattingButtonCallback});

  @override
  ConsumerState<CardListTab> createState() => _CardListTabState();
}

class _CardListTabState extends ConsumerState<CardListTab>
    implements CardCallbacks {
  late OverlayEntry loader;
  List<CardSummaryData> dataSet = [];
  late Future<CardSummaryResponse?> cardSummaryFuture;

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    _scrollController.addListener(_scrollListener);
    super.initState();
    cardSummaryFuture = ref
        .read(viewModelProvider)
        .getCardSummaryData(widget.cardType); // Store the future
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      // Scrolling down
      widget.cardFloattingButtonCallback.onFloattingButtonVisible(false);
    } else {
      // Scrolling up
      widget.cardFloattingButtonCallback.onFloattingButtonVisible(true);
    }
  }

  Widget loadRefData() {
    final cardPrimaryProvider = ref.read(cardListProvider(widget.cardType));
    return cardPrimaryProvider.when(data: (data) {
      if (data != null && data.globalResponse!.isValid!) {
        dataSet.clear();
        for (var cardInfo in data.data!) {
          dataSet.add(CardSummaryData(
              accountCurrency: cardInfo.accountCurrency,
              accountModule: cardInfo.accountModule,
              accountName: cardInfo.accountName,
              accountNumber: cardInfo.accountNumber,
              accountStatus: cardInfo.accountStatus,
              accountType: cardInfo.accountType,
              cardType: cardInfo.cardType,
              showBalance: false,
              currentBalance: cardInfo.currentBalance,
              availableBalance: cardInfo.availableBalance,
              cardAccountNum: cardInfo.cardAccountNum,
              cardVendor: cardInfo.cardVendor,
              customerCode: cardInfo.customerCode));
        }

        // if (ref.read(tapSelectedIndex) != -1 &&
        //     ref.read(tapSelectedIndex) < dataSet.length &&
        //     ref.read(tapAvailableBalance) != "") {
        //   dataSet.elementAt(ref.read(tapSelectedIndex)).availableBalance =
        //       ref.read(tapAvailableBalance);
        //   dataSet.elementAt(ref.read(tapSelectedIndex)).showBalance = true;
        // }
        return ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: dataSet.length,
            controller: _scrollController,
            itemBuilder: (context, index) {
              return cardInfo(
                  context,
                  dataSet[index],
                  // AppHelper.colors
                  //     .elementAt(Random().nextInt(AppHelper.colors.length)),
                  [
                    Theme.of(context)
                            .extension<CustomThemes>()
                            ?.listCardPrimary ??
                        Theme.of(context).colorScheme.primary,
                    Theme.of(context)
                            .extension<CustomThemes>()
                            ?.listCardSecondary ??
                        Theme.of(context).colorScheme.primary,
                  ],
                  this,
                  index);
            });
      } else {
        return AppHelper.of(context).emptyView();
      }
    }, error: (Object error, StackTrace stackTrace) {
      return Center(child: Text(S.of(context).failed_load_info));
    }, loading: () {
      return const Center(child: CircularProgressIndicator());
    });
  }

  @override
  Widget build(BuildContext context) {
    return futureData();
  }

  Widget futureData() {
    return FutureBuilder<CardSummaryResponse?>(
        future: cardSummaryFuture,
        // ref.watch(viewModelProvider).getCardSummaryData(widget.cardType),
        builder: (context, AsyncSnapshot<CardSummaryResponse?> snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(S.of(context).failed_load_info),
            );
          } else if (!snapshot.hasData) {
            return builderLoader(MediaQuery.of(context).size.height,
                MediaQuery.of(context).size.width);
          } else {
            if (snapshot.data == null) {
              return AppHelper.of(context).emptyView();
            }
            if (snapshot.data != null && snapshot.data!.data == null ||
                snapshot.data!.data!.isEmpty) {
              return AppHelper.of(context).emptyView();
            }

            if (dataSet.isEmpty) {
              for (var cardInfo in snapshot.data!.data!) {
                dataSet.add(CardSummaryData(
                  accountCurrency: cardInfo.accountCurrency,
                  accountModule: cardInfo.accountModule,
                  accountName: cardInfo.accountName,
                  accountNumber: cardInfo.accountNumber,
                  accountStatus: cardInfo.accountStatus,
                  accountType: cardInfo.accountType,
                  cardType: cardInfo.cardType,
                  showBalance: false,
                  currentBalance: cardInfo.currentBalance,
                  availableBalance: cardInfo.availableBalance,
                  cardAccountNum: cardInfo.cardAccountNum,
                  cardVendor: cardInfo.cardVendor,
                  customerCode: cardInfo.customerCode,
                  maskedCard: cardInfo.maskedCard,
                  accountTypeCode: cardInfo.accountTypeCode,
                  accountTypeSubCode: cardInfo.accountTypeSubCode,
                  productBin: cardInfo.productBin,
                ));
              }
            }

            return ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: dataSet.length,
                controller: _scrollController,
                itemBuilder: (context, index) {
                  return cardInfo(
                      context,
                      dataSet[index],
                      [
                        Theme.of(context)
                                .extension<CustomThemes>()
                                ?.listCardPrimary ??
                            Theme.of(context).colorScheme.primary,
                        Theme.of(context)
                                .extension<CustomThemes>()
                                ?.listCardSecondary ??
                            Theme.of(context).colorScheme.primary,
                      ],
                      this,
                      index);
                });
          }
        });
  }

  Widget cardInfo(BuildContext context, CardSummaryData data,
      List<Color> colors, CardCallbacks callbacks, int index) {
    return GestureDetector(
      onTap: () async {
        if (await ConnectionStatusSingleton.getInstance().checkConnection()) {
          callbacks.onItemCall(data, colors);
        } else {
          showCustomSnackBar(context, S.of(context).no_internet);
        }
      },
      child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                  border: Border.all(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.listCardBorder ??
                          Theme.of(context).colorScheme.primary,
                      width: 1),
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
                              style: textBodyBold,
                              gradient: LinearGradient(
                                  colors: [
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.neoBasePrimary ??
                                        Theme.of(context).colorScheme.primary,
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.neoBaseSecondary ??
                                        Theme.of(context).colorScheme.primary,
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter),
                            ),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Text(data.maskedCard!,
                              style: textSmallBold.copyWith(
                                letterSpacing: 3,
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.listCardTextPrimary ??
                                    Theme.of(context).colorScheme.primary,
                              )),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () {
                                  callbacks.onShowBalance(data, index);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.listCardTertiary ??
                                          Colors.white.withOpacity(0.3),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(15))),
                                  child: Text(
                                    data.showBalance != null &&
                                            data.showBalance!
                                        ? data.availableBalance!
                                        : S.of(context).tap_for_balance,
                                    style: textSmall.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.viewForBalanceColor ??
                                            Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppHelper.getOrgIcon(context, data.cardVendor ?? "",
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
              ))),
    );
  }

  @override
  void onItemCall(CardSummaryData data, List<Color> colors) {
    ref.read(selectedCardColor.notifier).state = colors;

    getCardDetailInfo(data, widget.cardType);
  }

  @override
  void onShowBalance(CardSummaryData data, int index) {
    if (ref.read(tapSelectedIndex) == index && ref.read(tapShowBalance)) {
      ref.read(tapShowBalance.notifier).state = false;
      setState(() {});
    } else {
      onUpdate(data, index);
    }

    //Show Balance Update login
    // if (data.availableBalance != null && data.availableBalance!.isNotEmpty) {
    //   setState(() {
    //     data.showBalance = !data.showBalance!;
    //     dataSet[index] = data;
    //   });
    // } else {
    // onUpdate(data, index);
    // }
  }

  Future<void> onUpdate(CardSummaryData data, int index) async {
    AppHelper.showLoader(context, loader);
    CardBalanceResponse? response =
        await ref.read(cardBalanceProvider(data.accountNumber ?? '').future);
    AppHelper.hideLoader(loader);

    if (response != null && dataSet.isNotEmpty) {
      String balance;
      try {
        balance = response.data?.availableAmount ?? "0.00";
        balance = double.parse(balance).formatWithCommasAndTwoDecimals();
      } catch (e) {
        balance = "0.00";
      }
      // ref.read(tapAvailableBalance.notifier).state =
      //     '${data.accountCurrency} $balance';
      // ref.read(tapSelectedIndex.notifier).state = index;
      // ref.read(tapShowBalance.notifier).state = true;
      setState(() {
        data.showBalance = !data.showBalance!;
        data.availableBalance = balance;
        dataSet[index] = data;
      });
    } else {
      showCustomSnackBar(context, S.of(context).failed_load_info);
    }
  }

  Future<void> getCardDetailInfo(CardSummaryData data, String cardType) async {
    AppHelper.showLoader(context, loader);
    CreditCardDetailResponse? response = await ref.read(
        cardDetailProvider(Tuple2(data.cardAccountNum, data.accountNumber))
            .future);
    AppHelper.hideLoader(loader);
    if (response != null && response.globalResponse!.isValid!) {
      ref.read(selectedCardSummaryInfo.notifier).state = data;
      ref.read(selectedCardDetailInfo.notifier).state = response.data!;
      // ignore: use_build_context_synchronously
      Navigator.of(context).pushNamed("/CardInfoTab", arguments: cardType);
    } else {
      // ignore: use_build_context_synchronously
      showCustomSnackBar(context, S.of(context).failed_load_info,
          isError: true);
    }
  }
}
