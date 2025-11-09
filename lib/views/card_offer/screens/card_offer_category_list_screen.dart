import 'dart:developer';

import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_offer/dom/offer_category_list_response.dart';
import 'package:mtb_smart_banking/views/card_offer/viewmodels/card_offer_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CardOfferCategoryListScreen extends ConsumerStatefulWidget {
  const CardOfferCategoryListScreen({super.key});

  @override
  ConsumerState<CardOfferCategoryListScreen> createState() =>
      _CardOfferCategoryListScreenState();
}

class _CardOfferCategoryListScreenState
    extends ConsumerState<CardOfferCategoryListScreen>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 0;
  late TabController _tabController;

  late OfferCategoryListResponseData? originData;

  @override
  void initState() {
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final offerData = ref.watch(cardOfferCategoryListProvider);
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
        bottomNavigationBar: BottomAppBar(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 60,
          color: Theme.of(context)
                  .extension<CustomThemes>()
                  ?.bottomNavigationBarColor ??
              Theme.of(context).colorScheme.primary,
          shape: const CircularNotchedRectangle(),
          notchMargin: 5,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              bottomBarItem(context, "OFFER", Icons.local_offer_outlined,
                  callback: () {
                setState(() {
                  selectedIndex = 0;
                });
                _tabController.index = 0;
              }, isActive: selectedIndex == 0),
              bottomBarItem(
                context,
                "EMI",
                Icons.local_offer_outlined,
                callback: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                  _tabController.index = 1;
                },
                isActive: selectedIndex == 1,
              ),
              bottomBarItem(context, "BOGO", Icons.local_offer_outlined,
                  callback: () {
                setState(() {
                  selectedIndex = 2;
                });
                _tabController.index = 2;
              }, isActive: selectedIndex == 2),
            ],
          ),
        ),
        body: Column(
          children: [
            extendedAppbar(context, S.of(context).card_offer, true),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                      child: offerData.when(data: (data) {
                    if (data.globalResponse!.isValid! &&
                        data.data != null &&
                        data.data!.offerCatList != null &&
                        data.data!.promoImages != null) {
                      originData = data.data!;
                      // selectedCategoryList
                      //     .addAll(data.data!.offerCatList![0].categoryList ?? []);
                    }

                    return originData != null
                        ? Column(
                            children: [
                              const SizedBox(
                                height: 8,
                              ),
                              SizedBox(
                                height: 150,
                                width: double.infinity,
                                child: CarouselSlider(
                                  options: CarouselOptions(
                                    aspectRatio: 16 / 9,
                                    viewportFraction: 0.8,
                                    initialPage: 0,
                                    enableInfiniteScroll: true,
                                    autoPlay: true,
                                    autoPlayInterval:
                                        const Duration(seconds: 3),
                                    autoPlayAnimationDuration:
                                        const Duration(milliseconds: 800),
                                    autoPlayCurve: Curves.fastOutSlowIn,
                                  ),
                                  items: originData!.promoImages!.map((item) {
                                    return Builder(
                                      builder: (BuildContext context) {
                                        return GestureDetector(
                                          onTap: () {
                                            item.promoDetails =
                                                '<div style="font-size:18px;">  <h4 style="text-align: center;">Explore the Power of the CityMaxx American Express Card</h4><p>Exclusive Offers</p><ul>    <li>Earn up to BDT 5,000 cashback quarterly</li>    <li>Get extra interest on every purchase</li>    <li>Make the most out of international transactions</li>    <li>Get your personalized card instantly from branches</li></ul><p>Exclusive Offers</p><ul>    <li>Earn up to BDT 5,000 cashback quarterly</li>    <li>Get extra interest on every purchase</li>    <li>Make the most out of international transactions</li>    <li>Get your personalized card instantly from branches</li></ul><p>Exclusive Offers</p><ul>    <li>Earn up to BDT 5,000 cashback quarterly</li>    <li>Get extra interest on every purchase</li>    <li>Make the most out of international transactions</li>    <li>Get your personalized card instantly from branches</li></ul><p>Exclusive Offers</p><ul>    <li>Earn up to BDT 5,000 cashback quarterly</li>    <li>Get extra interest on every purchase</li>    <li>Make the most out of international transactions</li>    <li>Get your personalized card instantly from branches</li></ul><p>Exclusive Offers</p><ul>    <li>Earn up to BDT 5,000 cashback quarterly</li>    <li>Get extra interest on every purchase</li>    <li>Make the most out of international transactions</li>    <li>Get your personalized card instantly from branches</li></ul></div>';
                                            Navigator.of(context).pushNamed(
                                                '/CardOfferPromoDetailsScreen',
                                                arguments: item);
                                          },
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            elevation: 4,
                                            child: FadeInImage.assetNetwork(
                                              placeholder:
                                                  'assets/gif/spinner.gif',
                                              placeholderFit: BoxFit.scaleDown,
                                              image: item.imagePath!,
                                              fit: BoxFit.cover,
                                              imageErrorBuilder:
                                                  (context, url, error) =>
                                                      SvgPicture.asset(
                                                "assets/svg/profile_pic.svg",
                                                width: 40,
                                                height: 40,
                                                fit: BoxFit.cover,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .secondary,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }).toList(),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GridView.builder(
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2, // Number of columns
                                        crossAxisSpacing:
                                            8.0, // Spacing between columns
                                        mainAxisSpacing:
                                            8.0, // Spacing between rows
                                      ),
                                      shrinkWrap: true,
                                      // todo comment this out and check the result
                                      physics: const ClampingScrollPhysics(),
                                      itemCount: originData!.offerCatList!
                                          .elementAt(selectedIndex)
                                          .categoryList!
                                          .length,
                                      itemBuilder:
                                          (BuildContext context, int indext) {
                                        final selectedCategoryList = originData!
                                            .offerCatList!
                                            .elementAt(selectedIndex)
                                            .categoryList!;
                                        return GestureDetector(
                                          onTap: () {
                                            log('Category Name : ${selectedCategoryList.elementAt(indext).name}');
                                            Navigator.of(context).pushNamed(
                                                '/CardOfferPromoDetailsScreen',
                                                arguments: selectedCategoryList
                                                    .elementAt(indext));
                                          },
                                          child: Card(
                                            elevation: 4,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  FadeInImage.assetNetwork(
                                                    placeholder:
                                                        'assets/gif/spinner.gif',
                                                    placeholderFit:
                                                        BoxFit.scaleDown,
                                                    image: selectedCategoryList[
                                                            indext]
                                                        .logo!,
                                                    imageErrorBuilder:
                                                        (context, url, error) =>
                                                            SvgPicture.asset(
                                                      "assets/svg/profile_pic.svg",
                                                      width: 40,
                                                      height: 40,
                                                      fit: BoxFit.cover,
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .secondary,
                                                    ),
                                                  ),
                                                  Text(
                                                    selectedCategoryList[indext]
                                                        .name!,
                                                    textAlign: TextAlign.center,
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                ),
                              )
                            ],
                          )
                        : Container();
                  }, error: (Object error, StackTrace stackTrace) {
                    return Text(S.of(context).failed_load_info);
                  }, loading: () {
                    return Center(
                        child: Lottie.asset("assets/json/ic_mtb_loader.json",
                            height: 150.0));
                  }))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
