import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/dashboard/models/explore_mtb.dart';
import 'package:mtb_smart_banking/views/dashboard/view_model/dashboard_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class PriviledgeView extends ConsumerStatefulWidget {
  const PriviledgeView({super.key});

  @override
  ConsumerState<PriviledgeView> createState() => _PriviledgeViewState();
}

class _PriviledgeViewState extends ConsumerState<PriviledgeView> {
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    final cardOffers = ref.watch(sliderImagesProvider("priviledge"));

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
            extendedAppbar(context, "MTB Privilege", false),
            Expanded(
              child: Column(
                children: [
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
                                      controller: _controller,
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
                                        return cardOfferItem(data.data!.offers!
                                            .elementAt(index));
                                      },
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(bottom: minHeight),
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
                                            margin: const EdgeInsets.symmetric(
                                                vertical: 8.0, horizontal: 4.0),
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
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                          padding: EdgeInsets.zero,
                          scrollDirection: Axis.vertical,
                          itemCount: privilegeDataSet.length,
                          itemBuilder: (BuildContext context, int index) {
                            return priviledgeItemView(
                                privilegeDataSet.elementAt(index));
                          }),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget priviledgeItemView(PrivilegeModel item) {
    return InkWell(
      onTap: () async {
        await AppHelper.launchURL(item.url);
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: CustomStyle.of(context).getCBoxdecortion(),
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
          child: Row(
            children: [
              Icon(item.icon,
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.primaryAltarColor ??
                      Theme.of(context).colorScheme.primary),
              SizedBox(
                width: minHeight,
              ),
              Text(
                item.title,
                style: textMedium.copyWith(
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.textPrimary ??
                        Theme.of(context).colorScheme.primary),
              ),
              const Spacer(),
              Icon(FontAwesomeIcons.angleRight,
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.primaryAltarColor ??
                      Theme.of(context).colorScheme.primary),
            ],
          ),
        ),
      ),
    );
  }
}
