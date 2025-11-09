// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/dotted_separator.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/microsite/view_models/microsite_viewmodel.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class MicrositeHistory extends ConsumerStatefulWidget {
  // "Type", "Title", "Button", "Terms & Conditions"
  Tuple4<String, String, String, String> service;
  MicrositeHistory({super.key, required this.service});

  @override
  ConsumerState<MicrositeHistory> createState() => _MicrositeHistoryState();
}

class _MicrositeHistoryState extends ConsumerState<MicrositeHistory> {
  late OverlayEntry loader;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final histories = ref.watch(micrositeHistoryProvider(widget.service.item1));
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
            opacity: 1,
            duration: const Duration(milliseconds: 500),
            child: Visibility(
              visible: true,
              child: FloatingActionButton.extended(
                onPressed: () async {
                  if (await ConnectionStatusSingleton.getInstance()
                      .checkConnection()) {
                    AppHelper.showLoader(context, loader);
                    MicroContentResp response = await ref.read(
                        micrositeURLProvider(widget.service.item1).future);
                    AppHelper.hideLoader(loader);

                    if (response.globalResponse != null &&
                        response.globalResponse!.isValid! &&
                        response.data != null &&
                        response.data!.url != null) {
                      Navigator.of(context).pushNamed("/MicrositeContent",
                          arguments: Tuple3(
                              MicroContentRespData(url: response.data!.url),
                              widget.service.item1,
                              widget.service.item3));
                    } else {
                      showCustomSnackBar(
                          context,
                          response.globalResponse != null &&
                                  response.globalResponse!.executionMessage !=
                                      null
                              ? response.globalResponse!.executionMessage!
                              : S.of(context).failed_load_info,
                          isError: true);
                    }
                  } else {
                    showCustomSnackBar(context, S.of(context).no_internet);
                  }
                },
                label: Text(widget.service.item3),
                backgroundColor: Theme.of(context).colorScheme.primary,
                icon: const Icon(
                  Icons.add,
                ),
                elevation: 1,
              ),
            ),
          ),
          body: Column(
            children: [
              extendedAppbar(context, widget.service.item2, false),
              Expanded(
                child: histories.when(data: (data) {
                  return data.data != null && data.data!.isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: data.data!.length,
                              itemBuilder: (context, index) {
                                return historyItem(data.data!.elementAt(index));
                              }),
                        )
                      : noDataFoundWidget(
                          context,
                          data.globalResponse != null &&
                                  data.globalResponse!.executionMessage != null
                              ? data.globalResponse!.executionMessage!
                              : S.of(context).failed_load_info,
                        );
                }, error: (Object error, StackTrace stackTrace) {
                  return Text(S.of(context).failed_load_info);
                }, loading: () {
                  return Center(
                      child: Lottie.asset("assets/json/ic_mtb_loader.json",
                          height: 150.0));
                }),
              ),
            ],
          )),
    );
  }

  Widget historyItem(MicrositeHistoryRespData data) => Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: CustomStyle.of(context).getCBoxdecortion(),
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (data.variation!.isNotEmpty && data.items!.isNotEmpty)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data.businessDate!,
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            Text(
                              data.items!,
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                          ],
                        ),
                      ),
                    if (data.qty!.isNotEmpty)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Seat No(s)",
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            Text(
                              data.qty!,
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Order ID", style: textSmall),
                          Text(
                            data.billNo!,
                            style: textSemiLarge.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      AppHelper.getCurrencyFormatedText(
                          double.parse(data.totalAmount ?? "0"),
                          S.of(context).currency_bdt),
                      style: textLarge.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Amount", style: textSmall),
                          Text(
                              AppHelper.getCurrencyFormatedText(
                                  double.parse(data.billAmount!),
                                  S.of(context).currency_bdt),
                              style: textBodyBold.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("VAT", style: textSmall),
                          Text(
                              AppHelper.getCurrencyFormatedText(
                                  double.parse(data.vAT!),
                                  S.of(context).currency_bdt),
                              style: textBodyBold.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Charge", style: textSmall),
                          Text(
                              AppHelper.getCurrencyFormatedText(
                                  double.parse(data.charge!),
                                  S.of(context).currency_bdt),
                              style: textBodyBold.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: DottedSeparator(color: Colors.grey),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Status", style: textSmall),
                          Text(data.status!,
                              style: textBody.copyWith(
                                  color: data.status!.toUpperCase() == "BOOKED"
                                      ? Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.success ??
                                          Theme.of(context).colorScheme.primary
                                      : Colors.red)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Journey Date", style: textSmall),
                          Text(data.variation!,
                              style: textBody.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary)),
                        ],
                      ),
                    ),
                    if (!data.isCancellable!)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                                height: 32.0,
                                width: 32.0,
                                decoration: const BoxDecoration(
                                    color: Colors.red,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(5))),
                                child: IconButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: () async {
                                      await showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                            title:
                                                const Text('Cancel Booking?'),
                                            content: const Text(
                                                'Are you sure you want to cancel this?'),
                                            actions: <Widget>[
                                              TextButton(
                                                child: Text(
                                                  S.of(context).no,
                                                ),
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                },
                                              ),
                                              const SizedBox(height: 16),
                                              TextButton(
                                                  child: Text(
                                                    S.of(context).yes,
                                                  ),
                                                  onPressed: () async {
                                                    AppHelper.showLoader(
                                                        context, loader);
                                                    final response = await ref.read(
                                                        micrositeCancelProvider(
                                                                Tuple2(
                                                                    widget
                                                                        .service
                                                                        .item1,
                                                                    data.billNo!))
                                                            .future);
                                                    AppHelper.hideLoader(
                                                        loader);
                                                    if (response.globalResponse !=
                                                            null &&
                                                        response.globalResponse!
                                                            .isValid!) {
                                                      Navigator.of(context)
                                                          .pop();
                                                      showCustomSnackBar(
                                                          context,
                                                          "Cancelled successfully");
                                                      setState(() {});
                                                    } else {
                                                      showCustomSnackBar(
                                                          context,
                                                          "Unable to remove data. Please try again!");
                                                    }

                                                    // if (response.globalResponse !=
                                                    //         null &&
                                                    //     response.globalResponse!
                                                    //         .isValid! &&
                                                    //     response.data != null) {
                                                    //   Navigator.of(context).popAndPushNamed(
                                                    //       "/MicrositeContent",
                                                    //       arguments: Tuple3(
                                                    //           MicroContentRespData(
                                                    //               url: response
                                                    //                   .data!
                                                    //                   .formTemplate!),
                                                    //           widget.service
                                                    //               .item1,
                                                    //           widget.service
                                                    //               .item2));
                                                    // } else {
                                                    //   showCustomSnackBar(
                                                    //       context,
                                                    //       "Unable to remove data. Please try again!");
                                                    // }
                                                  }),
                                            ]),
                                      );
                                    },
                                    icon: const Icon(
                                      FontAwesomeIcons.times,
                                      color: Colors.white,
                                    )))
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}
