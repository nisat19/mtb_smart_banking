import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/dashboard/models/dashboard_item.dart';
import 'package:mtb_smart_banking/views/dashboard/view_model/dashboard_view_model.dart';
import 'package:mtb_smart_banking/views/dashboard/views/dashboard_common.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class ExploreMTB extends ConsumerStatefulWidget {
  const ExploreMTB({super.key});

  @override
  ConsumerState<ExploreMTB> createState() => _ExploreMTBState();
}

class _ExploreMTBState extends ConsumerState<ExploreMTB> {
  late OverlayEntry loader;
  bool scrollTop = false;
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  Container accCardSliderItem(AccountData data) {
    return Container(
      margin: const EdgeInsets.all(5.0),
      child: InkWell(
        onTap: () {
          data.bgColors = [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.secondary
          ];
          data.bgPattern = "0";
          Navigator.of(context)
              .pushNamed('/AccountDetailsTrnxScreen', arguments: data);
        },
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(5.0)),
          child: Stack(
            children: <Widget>[
              Container(
                  width: double.infinity,
                  height: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Theme.of(context).colorScheme.primary,
                          Theme.of(context).colorScheme.secondary
                        ],
                      ),
                      image: const DecorationImage(
                          image: AssetImage("assets/png/ic_bg_pattern.png"),
                          fit: BoxFit.fitHeight,
                          alignment: Alignment.centerRight),
                      borderRadius: const BorderRadius.all(Radius.circular(0))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.accountType ?? "",
                            style: textMedium.copyWith(
                                color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.headerSubText ??
                                Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            data.accountNumber ?? "",
                            style: textSmall.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                          const Spacer(),
                          Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4.0, horizontal: 8.0),
                              decoration: CustomStyle.of(context)
                                  .getCBoxdecortion()
                                  .copyWith(
                                      color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.dashboardCardBgSecondary ??
                                    Colors.white.withOpacity(0.3),),
                              child: Text(
                                S.of(context).tap_for_balance,
                                style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.dashboardCardTitle ??
                                      Colors.white,
                                  fontWeight: FontWeight.bold),
                              )),
                        ],
                      ),
                      const Icon(
                        FontAwesomeIcons.solidArrowAltCircleRight,
                        color: Colors.white,
                      )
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
    final cardOffers = ref.watch(sliderImagesProvider("explore_mtb"));

    return SingleChildScrollView(
      child: Column(
        children: [
          Column(
            children: [
              SizedBox(
                height: minHeight,
              ),
              DashboardCommon.of(ref, null)
                  .dashboardItem(context, exploreData[0]),
              DashboardCommon.of(ref, null)
                  .dashboardItem(context, exploreData[1]),
            ],
          ),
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
                              options: CarouselOptions(
                                  aspectRatio:
                                      double.parse(data.data!.viewport ?? "1"),
                                  enlargeCenterPage: true,
                                  autoPlayInterval: const Duration(seconds: 5),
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
                                        color: (Theme.of(context).brightness ==
                                                    Brightness.dark
                                                ? Colors.white
                                                : Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)
                                            .withOpacity(_current == entry.key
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
          Column(
            children: [
              DashboardCommon.of(ref, null)
                  .dashboardItem(context, exploreData[2]),
            ],
          ),
          InkWell(
            onTap: () async {
              await AppHelper.launchURL("https://mtbekyc.mutualtrustbank.com/");
            },
            child: Container(
              decoration: BoxDecoration(color: Colors.grey.shade200),
              padding: EdgeInsets.all(minHeight),
              width: double.infinity,
              child: AppHelper.of(context).getNetworkImage(
                  "https://mbank.mutualtrustbank.com/ibmwtcs/html/images/extra/Measy.png"),
            ),
          ),
          DashboardCommon.of(ref, null).dashboardItem(context, exploreData[3]),
          SizedBox(
            height: minHeight * 2,
          )
        ],
      ),
    );
  }

  Widget accCardSlider(BuildContext context, List<AccountData> data) {
    List<Widget> sliderItems =
        data.map((item) => accCardSliderItem(item)).toList();

    return Column(
      children: [
        SizedBox(
          height: minHeight,
        ),
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              decoration: BoxDecoration(color: Colors.grey.shade200),
              padding: EdgeInsets.all(minHeight / 2),
              child: CarouselSlider(
                items: sliderItems,
                controller: _controller,
                options: CarouselOptions(
                  autoPlay: false,
                  enlargeCenterPage: true,
                  aspectRatio: 3.0,
                  viewportFraction: 1,
                  onPageChanged: (index, reason) {
                    setState(() => _current = index);
                  },
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: minHeight),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: sliderItems.asMap().entries.map((entry) {
                  return GestureDetector(
                    onTap: () => _controller.animateToPage(entry.key),
                    child: Container(
                      width: 12.0,
                      height: 12.0,
                      margin: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 4.0),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: (Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)
                              .withOpacity(_current == entry.key ? 0.9 : 0.4)),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
        SizedBox(
          height: minHeight * 2,
        ),
      ],
    );
  }
}
