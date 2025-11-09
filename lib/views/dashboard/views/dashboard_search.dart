import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/dashboard/models/dashboard_item.dart';
import 'package:mtb_smart_banking/views/dashboard/view_model/dashboard_view_model.dart';
import 'package:mtb_smart_banking/views/dashboard/views/dashboard_common.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class DashboardSearch extends ConsumerStatefulWidget {
  const DashboardSearch({super.key});

  @override
  ConsumerState<DashboardSearch> createState() => _DashboardSearchState();
}

class _DashboardSearchState extends ConsumerState<DashboardSearch> {
  late OverlayEntry loader;
  bool scrollTop = false;
  List<DashboardItem> items = [];
  List<DashboardItem> searchItems = [];
  final TextEditingController _searchController = TextEditingController();
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    initializeData();
    super.initState();
  }

  onSearchTextChanged(String text) async {
    searchItems.clear();
    if (text.isEmpty) {
      setState(() {});
      return;
    }

    for (var data in items) {
      if (data.name.toLowerCase().contains(text.toLowerCase())) {
        bool hasData = false;
        for (var e in searchItems) {
          if (e.name.toLowerCase() == data.name.toLowerCase()) {
            hasData = true;
          }
        }
        if (!hasData) {
          searchItems.add(data);
        }
      }
    }

    if (searchItems.length == 2) {
      searchItems.add(DashboardItem(
        name: "",
        image: "",
        route: '',
        serviceType: "",
      ));
    } else if (searchItems.length == 1) {
      searchItems.add(DashboardItem(
        name: "",
        image: "",
        route: '',
        serviceType: "",
      ));
      searchItems.add(DashboardItem(
        name: "",
        image: "",
        route: '',
        serviceType: "",
      ));
    }

    setState(() {});
  }

  void clearSearch() {
    _searchController.clear();
    searchItems.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final appBarHeight = (screenWidth * 110) / 402;
    final cardOffers = ref.watch(sliderImagesProvider("dashboard_search"));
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
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                    height: appBarHeight, // Status bar + AppBar height
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.headerPrimary ??
                              Theme.of(context).colorScheme.primary,
                          Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.headerSecondary ??
                              Theme.of(context).colorScheme.primary
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    )),
                Positioned.fill(
                  child: Image.asset(
                    Theme.of(context)
                            .extension<CustomThemes>()
                            ?.headerBgSecondaryAsset ??
                        "assets/png/header_m_line.png",
                    fit: BoxFit.fitHeight,
                  ),
                ),
                SafeArea(
                  child: AppBar(
                    iconTheme: IconThemeData(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.headerText ??
                            Colors.white),
                    automaticallyImplyLeading: true,
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: Colors.transparent,
                    title: TextFormField(
                      controller: _searchController,
                      style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.headerText ??
                            Colors.white,
                      ),
                      cursorColor: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.headerText ??
                          Colors.white,
                      autofocus: true,
                      onChanged: (value) => onSearchTextChanged(value),
                      decoration: InputDecoration(
                          hintText: 'Search for services...',
                          hintStyle: textBody.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.headerText ??
                                  Colors.white),
                          labelStyle: textBody.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.headerText ??
                                  Colors.white),
                          border: InputBorder.none,
                          suffixIcon: IconButton(
                              onPressed: clearSearch,
                              icon: Icon(
                                Icons.search,
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.headerText ??
                                    Colors.white,
                              ),
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.headerText ??
                                  Colors.white)),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Column(
                      children: [
                        SizedBox(
                          height: minHeight,
                        ),
                        if (searchItems.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 16.0),
                                child:
                                    widgetTitleBold(context, "Search Result"),
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              Wrap(
                                  children: searchItems
                                      .map(
                                        (e) => DashboardCommon.of(ref, null)
                                            .dashboardItemView(
                                                context, e, false, false),
                                      )
                                      .toList()),
                            ],
                          ),
                        SizedBox(
                          height: minHeight,
                        ),
                        //topSearch(),
                        DashboardCommon.of(ref, null)
                            .dashboardItem(context, dashboardData[7]),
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
                                      padding:
                                          EdgeInsets.only(bottom: minHeight),
                                      child: CarouselSlider.builder(
                                        itemCount: data.data!.offers!.length,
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
                                          return cardOfferItem(data
                                              .data!.offers!
                                              .elementAt(index));
                                        },
                                      ),
                                    ),
                                    Padding(
                                      padding:
                                          EdgeInsets.only(bottom: minHeight),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: data.data!.offers!
                                            .asMap()
                                            .entries
                                            .map((entry) {
                                          return GestureDetector(
                                            onTap: () => _controller
                                                .animateToPage(entry.key),
                                            child: Container(
                                              width: 12.0,
                                              height: 12.0,
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 8.0,
                                                      horizontal: 4.0),
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: (Theme.of(context)
                                                                  .brightness ==
                                                              Brightness.dark
                                                          ? Colors.white
                                                          : Theme.of(context)
                                                                  .extension<
                                                                      CustomThemes>()
                                                                  ?.textPrimary ??
                                                              Theme.of(context)
                                                                  .colorScheme
                                                                  .primary)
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
                    SizedBox(
                      height: minHeight,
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

  Column topSearch() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          child: widgetTitleBold(context, "Top Search"),
        ),
        Wrap(
          children: [
            topSearchItem("Transfer"),
            topSearchItem("bKash"),
            topSearchItem("Nagad"),
            topSearchItem("Electricity"),
            topSearchItem("DPDC"),
            topSearchItem("Reward"),
            topSearchItem("Virtual Card"),
          ],
        ),
        SizedBox(
          height: minHeight,
        ),
      ],
    );
  }

  Padding topSearchItem(String title) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          _searchController.text = title;
        },
        child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(8.0)),
              color: Colors.grey.shade200,
            ),
            child: Text(
              title,
              style: textSmall.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            )),
      ),
    );
  }

  void initializeData() {
    List<DashboardItemFormat> data = dashboardData;
    if (data.isNotEmpty) {
      for (var element in data) {
        if (element.data.isNotEmpty) {
          for (int i = 0; i < element.data.length; i++) {
            bool hasData = false;
            for (var item in items) {
              if (item.name.toLowerCase() == element.data.elementAt(i).name) {
                hasData = true;
              }
            }
            if (!hasData) items.add(element.data.elementAt(i));

            if (element.data.elementAt(i).items != null &&
                element.data.elementAt(i).items!.isNotEmpty) {
              items.addAll(element.data
                  .elementAt(i)
                  .items!
                  .map((e) => DashboardItem(
                      name: e.name!,
                      image: e.image!,
                      route: e.serviceUrl!,
                      serviceType: e.serviceType ?? "",
                      iconData: e.iconData,
                      contentName: e.contentName ?? ""))
                  .toList());
            }
          }
        }
      }
    }
  }
}
