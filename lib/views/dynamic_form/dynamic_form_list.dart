import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/dynamic_form/model/dynamic_form_model.dart';
import 'package:mtb_smart_banking/views/dynamic_form/view_model/dynamic_form_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class DynamicFormList extends ConsumerStatefulWidget {
  Tuple2<String, String> service;
  DynamicFormList({super.key, required this.service});

  @override
  ConsumerState<DynamicFormList> createState() => _DynamicFormListState();
}

class _DynamicFormListState extends ConsumerState<DynamicFormList> {
  final ScrollController _scrollController = ScrollController();
  final floatingVisibility = StateProvider((ref) => true);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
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
      ref.read(floatingVisibility.notifier).state = false;
    } else {
      // Scrolling up
      ref.read(floatingVisibility.notifier).state = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttonVisibility = ref.watch(floatingVisibility);
    final institueDetailProvider =
        ref.watch(dynamicFormViewProvider(widget.service.item1));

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
          opacity: buttonVisibility ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: Visibility(
            visible: buttonVisibility,
            child: FloatingActionButton.extended(
              onPressed: () async {
                Navigator.of(context)
                    .pushNamed("/DynamicFormView", arguments: widget.service)
                    .then((value) => () {});
              },
              label: const Text(
                "Add New",
              ),
              backgroundColor: Theme.of(context).colorScheme.primary,
              icon: const Icon(
                FontAwesomeIcons.plus,
                size: 14,
              ),
              elevation: 1,
            ),
          ),
        ),
        body: Column(
          children: [
            extendedAppbar(context, widget.service.item2, false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: institueDetailProvider.when(data: (data) {
                  if (data.globalResponse!.isValid! &&
                      data.data != null &&
                      data.data!.inputFields!.isNotEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).history,
                          style: textSemiMediumBold.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary),
                        ),
                        SizedBox(
                          height: minHeight,
                        ),
                        Expanded(
                          child: data.data!.histories != null &&
                                  data.data!.histories!.isNotEmpty
                              ? ListView.builder(
                                  padding: EdgeInsets.zero,
                                  controller: _scrollController,
                                  shrinkWrap: true,
                                  itemCount: data.data!.histories!.length,
                                  itemBuilder: (context, index) {
                                    if (data.data!.histories![index]
                                                .container !=
                                            null &&
                                        data.data!.histories![index].container!
                                            .isNotEmpty) {
                                      return Column(
                                        children: [
                                          itemContainer(data.data!
                                              .histories![index].container),
                                          SizedBox(
                                            height: minHeight,
                                          ),
                                        ],
                                      );
                                    } else {
                                      return noDataFoundWidget(
                                          context,
                                          data.globalResponse != null &&
                                                  data.globalResponse!
                                                          .executionMessage !=
                                                      null
                                              ? data.globalResponse!
                                                  .executionMessage!
                                              : S.of(context).failed_load_info);
                                    }
                                  },
                                )
                              : noDataFoundWidget(
                                  context,
                                  data.globalResponse != null &&
                                          data.globalResponse!
                                                  .executionMessage !=
                                              null
                                      ? data.globalResponse!.executionMessage!
                                      : S.of(context).failed_load_info),
                        ),
                      ],
                    );
                  } else {
                    return noDataFoundWidget(
                        context,
                        data.globalResponse != null &&
                                data.globalResponse!.executionMessage != null
                            ? data.globalResponse!.executionMessage!
                            : S.of(context).failed_load_info);
                  }
                }, error: (Object error, StackTrace stackTrace) {
                  return Text(S.of(context).failed_load_info);
                }, loading: () {
                  return Center(
                      child: Lottie.asset("assets/json/ic_mtb_loader.json",
                          height: 150.0));
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget itemContainer(List<HistoryContainer>? container) {
    return Container(
      decoration: CustomStyle.of(context).getCBoxdecortion(),
      child: ListView.builder(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: container!.length,
        itemBuilder: (context, index) {
          switch (container[index].type!) {
            case 'Text':
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        container[index].label ?? "",
                        style: textBody.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        container[index].value ?? "",
                        style: textBody.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary),
                      ),
                    ),
                  ],
                ),
              );
            case 'Image':
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.memory(
                      base64Decode(container[index].value ?? ""),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          AppHelper.getDefaultPlaceHolder(
                              context, S.of(context).failed_load_image),
                    ),
                    Text(
                      container[index].label ?? "",
                      style: textSmall.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                  ],
                ),
              );
            default:
              Container();
          }
          return null;
        },
      ),
    );
  }
}
