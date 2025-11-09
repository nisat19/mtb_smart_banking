import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/dashboard/models/dashboard_item.dart';
import 'package:mtb_smart_banking/views/dashboard/view_model/dashboard_view_model.dart';
import 'package:mtb_smart_banking/views/dashboard/views/dashboard_common.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class DashboardServices extends ConsumerStatefulWidget {
  const DashboardServices({super.key});

  @override
  ConsumerState<DashboardServices> createState() => _DashboardServicesState();
}

class _DashboardServicesState extends ConsumerState<DashboardServices> {
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();
  late OverlayEntry loader;
  bool scrollTop = false;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cardOffers = ref.watch(sliderImagesProvider("services"));

    return SingleChildScrollView(
      child: Column(
        children: [
          Column(
            children: [
              SizedBox(
                height: minHeight,
              ),
              DashboardCommon.of(ref, null).dashboardItem(context, dashboardData[5]),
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
              DashboardCommon.of(ref, null).dashboardItem(context, dashboardData[6]),
              SizedBox(
                height: minHeight * 2,
              )
            ],
          ),
        ],
      ),
    );
  }
}
