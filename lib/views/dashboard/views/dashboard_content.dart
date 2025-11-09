import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/view_model/auth_view_model.dart';
import 'package:mtb_smart_banking/views/cards/card_list.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/dashboard/models/dashboard_item.dart';
import 'package:mtb_smart_banking/views/dashboard/view_model/dashboard_view_model.dart';
import 'package:mtb_smart_banking/views/dashboard/views/dashboard_common.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/school_fees/model/card_balance_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transaction_tracker/transaction_tracker_screem.dart';
import 'package:tuple/tuple.dart';

final accountDataProvider = StateProvider<List<AccountData>>((ref) => []);

class DashboardContent extends ConsumerStatefulWidget {
  const DashboardContent({super.key});

  @override
  ConsumerState<DashboardContent> createState() => _DashboardContentState();
}

class _DashboardContentState extends ConsumerState<DashboardContent> {
  late OverlayEntry loader;
  bool scrollTop = false;
  int _cardCarouselCurrent = 0;
  String dashboardUserName = "";

  final CarouselSliderController _cardCarouselController =
      CarouselSliderController();
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();
  int _currentBottom = 0;
  final CarouselSliderController _controllerBottom = CarouselSliderController();

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  Future<void> getCardDetailInfo(CardSummaryData data, String cardType) async {
    ref.read(selectedCardColor.notifier).state = [
      Theme.of(context).colorScheme.primary,
      Theme.of(context).colorScheme.secondary
    ];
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
    } else if (response != null) {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    } else {
      // ignore: use_build_context_synchronously
      showCustomSnackBar(context, S.of(context).failed_load_info,
          isError: true);
    }
  }

  Widget accCardSliderItem(AccountData data, int index) {
    return InkWell(
      onTap: () {
        if (data.cardType == "") {
          data.bgColors = [
            Theme.of(context).extension<CustomThemes>()?.listCardPrimary ??
                Theme.of(context).colorScheme.primary,
            Theme.of(context).extension<CustomThemes>()?.listCardSecondary ??
                Theme.of(context).colorScheme.secondary,
          ];
          data.bgPattern = "0";
          Navigator.of(context)
              .pushNamed('/AccountDetailsTrnxScreen', arguments: data);
        } else {
          getCardDetailInfo(
              CardSummaryData(
                  accountNumber: data.accountNumber,
                  accountName: data.accountName,
                  accountStatus: data.accountStatus,
                  currentBalance: data.currentBalance,
                  availableBalance: data.availableBalance,
                  accountCurrency: data.accountCurrency,
                  accountType: data.cardType,
                  accountModule: data.accountModule,
                  accountTypeCode: data.accountTypeCode,
                  accountTypeSubCode: data.accountTypeSubCode,
                  joitOrOwn: data.joitOrOwn,
                  cardType: data.cardType,
                  customerCode: data.customerCode,
                  cardAccountNum: data.cardAccountNum,
                  maskedCard: data.maskedCard,
                  statusBO: data.statusBO,
                  statusFO: data.statusFO,
                  productBin: data.productBin,
                  showBalance: data.isBalanceVisible,
                  cardVendor: data.cardVendor),
              "card_summary");
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(15)),
          child: Stack(
            children: <Widget>[
              SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: Image.asset(
                    Theme.of(context).extension<CustomThemes>()?.cardBgAsset ??
                        "assets/png/acc_cotainer.png",
                    fit: BoxFit.fill,
                  )),
              Positioned(
                right: -50,
                bottom: -50,
                child: Opacity(
                  opacity: 0.1,
                  child: Lottie.asset(
                      Theme.of(context).extension<CustomThemes>()?.cardBgAnim ??
                          "assets/json/acc_bg_anim.json",
                      width: 200,
                      fit: BoxFit.fill,
                      reverse: true),
                ),
              ),
              Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.accountType ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textBodyBold.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.dashboardCardTitle ??
                              Colors.white,
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        data.accountNumber ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textSmall.copyWith(
                            letterSpacing: 3,
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.headerSubText ??
                                Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      InkWell(
                        onTap: () async {
                          if (data.cardType != "") {
                            AppHelper.showLoader(context, loader);
                            CardBalanceResponse? response = await ref.read(
                                cardBalanceProvider(data.accountNumber ?? '')
                                    .future);
                            AppHelper.hideLoader(loader);
                            if (response != null) {
                              String balance;
                              try {
                                balance =
                                    response.data?.availableAmount ?? '0.0';
                                balance =
                                    double.parse(balance.replaceAll(",", ""))
                                        .formatWithCommasAndTwoDecimals();
                              } catch (e) {
                                balance = "0.00";
                              }
                              List<AccountData> items =
                                  ref.read(accountDataProvider);
                              for (int i = 0; i < items.length; i++) {
                                if (index == i) {
                                  items[i].isBalanceVisible =
                                      !items[i].isBalanceVisible;
                                  items[i].availableBalance = balance;
                                } else {
                                  items[i].isBalanceVisible = false;
                                }
                              }
                              ref.read(accountDataProvider.notifier).state =
                                  items;
                            } else {
                              showCustomSnackBar(
                                  context, S.of(context).failed_load_info);
                            }
                          } else {
                            List<AccountData> items =
                                ref.read(accountDataProvider);
                            for (int i = 0; i < items.length; i++) {
                              if (index == i) {
                                items[i].isBalanceVisible =
                                    !items[i].isBalanceVisible;
                              } else {
                                items[i].isBalanceVisible = false;
                              }
                            }
                            ref.read(accountDataProvider.notifier).state =
                                items;
                          }

                          setState(() {});
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 16.0),
                            decoration: BoxDecoration(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.dashboardCardBgSecondary ??
                                    Colors.white.withOpacity(0.3),
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(20))),
                            child: Text(
                              data.isBalanceVisible
                                  ? AppHelper.getCurrencyFormatedText(
                                      double.parse(data.availableBalance!
                                          .replaceAll(",", "")),
                                      data.accountCurrency ??
                                          S.of(context).currency_bdt)
                                  : S.of(context).tap_for_balance,
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.dashboardCardTitle ??
                                      Colors.white,
                                  fontWeight: FontWeight.bold),
                            )),
                      ),
                    ],
                  ))
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cardOffers = ref.watch(sliderImagesProvider("dashboard_top"));
    final cardOffersBottom =
        ref.watch(sliderImagesProvider("dashboard_bottom"));
    final accountDataState = ref.watch(accountDataProvider);

    SizeConfig().init(context);
    final userProfileProvider = ref.watch(userProfileResultState);
    final profilePhotoProvider = ref.watch(profilePhotoStateProvider);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(10.0),
                        bottomLeft: Radius.circular(10.0)),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Theme.of(context)
                                .extension<CustomThemes>()
                                ?.headerPrimary ??
                            Theme.of(context).colorScheme.primary,
                        Theme.of(context)
                                .extension<CustomThemes>()
                                ?.headerSecondary ??
                            Theme.of(context).colorScheme.primary,
                      ],
                    )),
                width: MediaQuery.of(context).size.width,
                child: Stack(
                  children: [
                    ClipRRect(
                        borderRadius: const BorderRadius.only(
                            bottomRight: Radius.circular(10.0),
                            bottomLeft: Radius.circular(10.0)),
                        child: Image.asset(
                          Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.headerBgAsset ??
                              "assets/png/mtb_theme_logo_primary.png",
                          width: double.infinity,
                          height: 230,
                          fit: BoxFit.fill,
                        )),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 32.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.of(context).pushNamed(
                                          "/ProfilePhoto",
                                          arguments:
                                              userProfileProvider.profileImage);
                                    },
                                    child: AppHelper.of(context)
                                        .getProfilePicture(
                                            profilePhotoProvider, 3,
                                            borderColor: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.headerText ??
                                                Colors.white),
                                  ),
                                  SizedBox(
                                    width: minHeight,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "${S.of(context).welcome} to MTB Neo",
                                          style: textSmall.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.headerSubText ??
                                                  Colors.white),
                                        ),
                                        Text(
                                          userProfileProvider.custName ?? "",
                                          style: textBodyBold.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.headerText ??
                                                  Colors.white),
                                        ),
                                        if (userProfileProvider.userReadOnly ==
                                            "1")
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8.0, vertical: 2.0),
                                            decoration: const BoxDecoration(
                                                color: Colors.amber,
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(16.0))),
                                            child: Text(
                                              "Read Only",
                                              style: textSmallBold.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.textPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                  fontSize: 12),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.of(context)
                                          .pushNamed("/DashboardSearch");
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(
                                        FontAwesomeIcons.search,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.headerText ??
                                            Colors.white,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      await logout(context);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(
                                        FontAwesomeIcons.arrowRightToBracket,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.headerText ??
                                            Colors.white,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        DashboardCommon.of(ref, null).dashboardItem(
                            context, dashboardData[0],
                            isHeader: true),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: minHeight,
              ),
              DashboardCommon.of(ref, null)
                  .dashboardItem(context, dashboardData[1]),
              accountDataState.isNotEmpty
                  ? accCardSlider(context, accountDataState)
                  : Container(),
              DashboardCommon.of(ref, null)
                  .dashboardItem(context, dashboardData[2]),
              cardOffers.when(
                  loading: () => builderLoader(80, double.infinity),
                  error: (error, stackTrace) {
                    return Container();
                  },
                  data: (data) {
                    return data.globalResponse != null &&
                            data.globalResponse!.isValid! &&
                            data.data != null &&
                            data.data!.offers != null &&
                            data.data!.offers!.isNotEmpty
                        ? Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: minHeight),
                                child: CarouselSlider.builder(
                                  itemCount: data.data!.offers!.length,
                                  controller: _controller,
                                  options: CarouselOptions(
                                      aspectRatio: double.parse(
                                          data.data!.viewport ?? "1"),
                                      enlargeCenterPage: true,
                                      autoPlayInterval:
                                          const Duration(seconds: 5),
                                      autoPlay: true,
                                      viewportFraction: 1,
                                      onPageChanged: (index, reason) {
                                        setState(() => _current = index);
                                      }),
                                  itemBuilder: (ctx, index, realIdx) {
                                    return cardOfferItem(
                                        data.data!.offers!.elementAt(index));
                                  },
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: minHeight),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: data.data!.offers!
                                      .asMap()
                                      .entries
                                      .map((entry) {
                                    return GestureDetector(
                                      onTap: () =>
                                          _controller.animateToPage(entry.key),
                                      child: Container(
                                        width: 12.0,
                                        height: 12.0,
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 8.0, horizontal: 4.0),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color:
                                                (Theme.of(context).brightness ==
                                                            Brightness.dark
                                                        ? Colors.white
                                                        : Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)
                                                    .withOpacity(
                                                        _current == entry.key
                                                            ? 0.9
                                                            : 0.4)),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          )
                        : Container();
                  }),
              DashboardCommon.of(ref, null)
                  .dashboardItem(context, dashboardData[3]),
              DashboardCommon.of(ref, null)
                  .dashboardItem(context, dashboardData[4]),
              SizedBox(
                height: minHeight,
              ),
              cardOffersBottom.when(
                  loading: () => builderLoader(80, double.infinity),
                  error: (error, stackTrace) {
                    return Container();
                  },
                  data: (data) {
                    return data.globalResponse != null &&
                            data.globalResponse!.isValid! &&
                            data.data != null &&
                            data.data!.offers != null &&
                            data.data!.offers!.isNotEmpty
                        ? Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: minHeight),
                                child: CarouselSlider.builder(
                                  itemCount: data.data!.offers!.length,
                                  controller: _controllerBottom,
                                  options: CarouselOptions(
                                      aspectRatio: double.parse(
                                          data.data!.viewport ?? "1"),
                                      enlargeCenterPage: true,
                                      autoPlayInterval:
                                          const Duration(seconds: 5),
                                      autoPlay: true,
                                      viewportFraction: 1,
                                      onPageChanged: (index, reason) {
                                        setState(() => _currentBottom = index);
                                      }),
                                  itemBuilder: (ctx, index, realIdx) {
                                    return cardOfferItem(
                                        data.data!.offers!.elementAt(index));
                                  },
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(bottom: minHeight),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: data.data!.offers!
                                      .asMap()
                                      .entries
                                      .map((entry) {
                                    return GestureDetector(
                                      onTap: () => _controllerBottom
                                          .animateToPage(entry.key),
                                      child: Container(
                                        width: 12.0,
                                        height: 12.0,
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 8.0, horizontal: 4.0),
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: (Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? Colors.white
                                                    : Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)
                                                .withOpacity(
                                                    _currentBottom == entry.key
                                                        ? 0.9
                                                        : 0.4)),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          )
                        : Container();
                  }),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: widgetTitleBold(context, "Your Expenses"),
              ),
              const TransactionTrackerScreen(),
              SizedBox(
                height: minHeight * 2,
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget accCardSlider(BuildContext context, List<AccountData> data) {
    dashboardUserName = data.first.accountName ?? "";

    List<Widget> sliderItems = [];
    for (int i = 0; i < data.length; i++) {
      sliderItems.add(accCardSliderItem(data[i], i));
    }

    return Column(
      children: [
        SizedBox(
          height: minHeight,
        ),
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            CarouselSlider(
              items: sliderItems,
              controller: _cardCarouselController,
              options: CarouselOptions(
                autoPlay: false,
                enlargeCenterPage: true,
                // aspectRatio: 2.2,
                height: 170,
                viewportFraction: 1,
                onPageChanged: (index, reason) {
                  setState(() => _cardCarouselCurrent = index);
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: minHeight),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: sliderItems.asMap().entries.map((entry) {
                  return GestureDetector(
                    onTap: () =>
                        _cardCarouselController.animateToPage(entry.key),
                    child: Container(
                      width: 10.0,
                      height: 10.0,
                      margin: const EdgeInsets.symmetric(
                          vertical: 4.0, horizontal: 2.0),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              (Theme.of(context).brightness == Brightness.dark
                                      ? Colors.white
                                      : Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)
                                  .withOpacity(_cardCarouselCurrent == entry.key
                                      ? 0.9
                                      : 0.4)),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
        SizedBox(
          height: minHeight,
        ),
      ],
    );
  }

  Future<void> logout(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          title:  Text(
            'Are you sure?',
            style: textBody.copyWith(color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary)
          ),
          content: Text(
            'Would you like to logout?',
            style: textBody.copyWith(
                color:
                    Theme.of(context).extension<CustomThemes>()?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(
                S.of(context).no,
                 style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            const SizedBox(height: 16),
            TextButton(
              child: Text(
                S.of(context).yes,
                 style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
              ),
              onPressed: () async {
                AppHelper.showLoader(context, loader);
                await ref.read(signOutProvider.future);
                AppHelper.hideLoader(loader);
                AppHelper.of(context).sesstionExpired(ref);
              },
            )
          ]),
    );
  }
}
