import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/dashboard/models/explore_mtb.dart';
import 'package:mtb_smart_banking/views/dashboard/view_model/dashboard_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class AtmInfoView extends ConsumerStatefulWidget {
  const AtmInfoView({super.key});

  @override
  ConsumerState<AtmInfoView> createState() => _AtmInfoViewState();
}

class _AtmInfoViewState extends ConsumerState<AtmInfoView> {
  final TextEditingController _searchController = TextEditingController();
  List<ATMInfo> atmModelList = [];
  List<ATMInfo> searchItems = [];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final appBarHeight = (screenWidth * 110) / 402;
    final atmProvider = ref.watch(atmInfoProvider(""));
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
                  AppBar(
                    iconTheme: IconThemeData(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.headerText ??
                          Colors.white, //change your color here
                    ),
                    automaticallyImplyLeading: true,
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: Colors.transparent,
                    // flexibleSpace: Container(
                    //   decoration: BoxDecoration(
                    //     gradient: LinearGradient(
                    //       colors: [
                    //         Theme.of(context).colorScheme.primary,
                    //         Theme.of(context).colorScheme.primary
                    //       ],
                    //       begin: Alignment.topLeft,
                    //       end: Alignment.bottomRight,
                    //     ),
                    //   ),
                    // ),
                    title: TextFormField(
                      controller: _searchController,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.headerText ??
                              Colors.white),
                      cursorColor: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.headerText ??
                          Colors.white,
                      autofocus: true,
                      onChanged: (value) => onSearchTextChanged(value),
                      decoration: InputDecoration(
                          hintText: 'Search MTB ATM Booth...',
                          hintStyle: textBody.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.headerText ??
                                  Colors.white),
                          border: InputBorder.none,
                          suffixIcon: IconButton(
                              onPressed: () =>
                                  onSearchTextChanged(_searchController.text),
                              icon: Icon(Icons.search,
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.headerText ??
                                      Colors.white),
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.headerText ??
                                  Colors.white)),
                    ),
                    systemOverlayStyle: SystemUiOverlayStyle(
                      statusBarColor: Colors.transparent,
                      statusBarIconBrightness: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.themeMode ??
                          Brightness.light,
                      statusBarBrightness: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.themeMode ??
                          Brightness.light,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: _searchController.text.isNotEmpty
                        ? searchItems.isNotEmpty
                            ? ListView.builder(
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.vertical,
                                itemCount: searchItems.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return atmItemView(
                                      searchItems.elementAt(index));
                                })
                            : noDataFoundWidget(
                                context, S.of(context).not_available)
                        : atmProvider.when(
                            loading: () => builderLoader(
                                MediaQuery.of(context).size.height,
                                MediaQuery.of(context).size.width),
                            error: (error, stackTrace) {
                              return noDataFoundWidget(
                                  context, 'No Data Found');
                            },
                            data: (data) {
                              if (data != null &&
                                  data.loadATMAllInfoAndroidResult != null &&
                                  data.loadATMAllInfoAndroidResult!
                                      .isNotEmpty) {
                                Map<String, dynamic> outerJson = jsonDecode(
                                    data.loadATMAllInfoAndroidResult!);

                                List<dynamic> atmList = outerJson['ATMList'];
                                atmModelList = atmList
                                    .map((atm) => ATMInfo.fromJson(atm))
                                    .toList();

                                if (atmModelList.isNotEmpty) {
                                  return ListView.builder(
                                      padding: EdgeInsets.zero,
                                      scrollDirection: Axis.vertical,
                                      itemCount: atmModelList.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return atmItemView(
                                            atmModelList.elementAt(index));
                                      });
                                } else {
                                  return noDataFoundWidget(
                                      context, 'No Data Found');
                                }
                              } else {
                                return noDataFoundWidget(
                                    context, 'No Data Found');
                              }
                            })),
              ),
            ],
          )),
    );
  }

  Padding atmItemView(ATMInfo info) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8.0),
          decoration: CustomStyle.of(context).getCBoxdecortion(),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(info.atmName,
                        style: textMedium.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary)),
                    Text(
                      info.atmAddress,
                      style: textSmall.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () async {
                  String googleUrl =
                      'https://www.google.com/maps/search/?api=1&query=${info.atmLat},${info.atmLon}';
                  await AppHelper.launchURL(googleUrl);
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    FontAwesomeIcons.directions,
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.primaryAltarColor ??
                        Theme.of(context).colorScheme.primary,
                  ),
                ),
              )
            ],
          )),
    );
  }

  onSearchTextChanged(String text) async {
    searchItems.clear();
    if (text.isEmpty) {
      setState(() {});
      return;
    }

    for (var data in atmModelList) {
      if (data.atmName.toLowerCase().contains(text.toLowerCase()) ||
          data.atmAddress.toLowerCase().contains(text.toLowerCase())) {
        searchItems.add(data);
      }
    }

    setState(() {});
  }
}
