import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/dom/branch_resonse_dom.dart';
import 'package:tuple/tuple.dart';

class AgentBankingView extends ConsumerStatefulWidget {
  const AgentBankingView({super.key});

  @override
  ConsumerState<AgentBankingView> createState() => _AgentBankingViewState();
}

class _AgentBankingViewState extends ConsumerState<AgentBankingView> {
  final TextEditingController _searchController = TextEditingController();
  List<BranchResponseData> atmModelList = [];
  List<BranchResponseData> searchItems = [];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final appBarHeight = (screenWidth * 110) / 402;
    final agentProvider = ref
        .watch(getMtbBranchListProvider(const Tuple4("", "", "", 'AGENTBANK')));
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
              Stack(alignment: Alignment.center, children: [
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
                        hintText: 'Search Agent Banking...',
                        hintStyle: textBody.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.headerText ??
                                Colors.white),
                        border: InputBorder.none,
                        suffixIcon: IconButton(
                          onPressed: () =>
                              onSearchTextChanged(_searchController.text),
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
                              Colors.white,
                        )),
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
              ]),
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
                        : agentProvider.when(
                            loading: () => builderLoader(
                                MediaQuery.of(context).size.height,
                                MediaQuery.of(context).size.width),
                            error: (error, stackTrace) {
                              return noDataFoundWidget(
                                  context, 'No Data Found');
                            },
                            data: (data) {
                              if (data.data != null && data.data!.isNotEmpty) {
                                atmModelList = data.data!;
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
                                      context,
                                      data.globalResponse!.executionMessage ??
                                          'No Data Found');
                                }
                              } else {
                                return noDataFoundWidget(
                                    context,
                                    data.globalResponse!.executionMessage ??
                                        'No Data Found');
                              }
                            })),
              ),
            ],
          )),
    );
  }

  Padding atmItemView(BranchResponseData info) {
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
                    Text(
                      info.branchName ?? "",
                      style: textMedium.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                    Text(
                      info.branchAddress ?? "",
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
                      'https://www.google.com/maps/search/?api=1&query=${info.latitude},${info.longitude}';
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
      if (data.branchName!.toLowerCase().contains(text.toLowerCase()) ||
          data.branchAddress!.toLowerCase().contains(text.toLowerCase())) {
        searchItems.add(data);
      }
    }

    setState(() {});
  }
}
