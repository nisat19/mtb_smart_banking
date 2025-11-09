/*
 * Created on Wed Dec 11 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/airport_service/models/airport_service_request_list_dom.dart';
import 'package:mtb_smart_banking/views/airport_service/viewmodels/AirportServiceViewModel.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class AirportServiceRequestListScreen extends ConsumerStatefulWidget {
  AirportServiceType airportServiceType;
  AirportServiceRequestListScreen(
      {super.key, required this.airportServiceType});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AirportservicerequestlistscreenState();
}

class _AirportservicerequestlistscreenState
    extends ConsumerState<AirportServiceRequestListScreen> {
  var cancleReasonList = [];

  @override
  Widget build(BuildContext context) {
    //Airport Service List Provider
    final airportServiceListProvider = ref.watch(
        airportServiceRequestedListProvider(Tuple2(widget.airportServiceType,
            ref.watch(isAirportRequestListRefreshProvider))));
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
              extendedAppbar(
                  context,
                  'Airport ${widget.airportServiceType == AirportServiceType.airportPicknDrop ? 'Pick & Drop' : 'Meet & Greet'}',
                  true),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed(
                            '/AirportServiceTermsConditionScreen',
                            arguments: {
                              widget.airportServiceType,
                            });
                      },
                      child: Container(
                        margin: const EdgeInsets.all(16),
                        padding: const EdgeInsets.symmetric(
                            vertical: 24.0, horizontal: 16),
                        decoration: CustomStyle.of(context)
                            .getCBoxdecortion()
                            .copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withOpacity(0.5),
                                border: Border.all(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary,
                            ),
                            Text('New Request',
                                style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary)),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: widgetTitleBold(context, 'Current Request List'),
                    ),
                    airportServiceListProvider.when(data: (data) {
                      final listData = data!.data;
                      List<AirportRequestSummary>? requestList = [];
                      if (listData != null && listData.cancelReasons != null) {
                        cancleReasonList = listData.cancelReasons!;
                      }
                      if (listData != null && listData.summary != null) {
                        requestList.addAll(listData.summary!);
                      }
                      return requestList.isNotEmpty
                          ? Expanded(
                              child: ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: requestList.length,
                                itemBuilder: (context, index) {
                                  //Pick Item Card Data
                                  final itemData = requestList[index];
                                  return Container(
                                    margin: const EdgeInsets.only(
                                        left: 16.0, right: 16.0, bottom: 8.0),
                                    padding: itemData.statusId == '3' ||
                                            itemData == '4'
                                        ? const EdgeInsets.all(16)
                                        : const EdgeInsets.all(0),
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion()
                                        .copyWith(
                                            border: Border.all(
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                                width: 1)),
                                    child: Row(
                                      children: [
                                        const SizedBox(
                                          width: 8.0,
                                        ),
                                        Icon(
                                          itemData.serviceType == 'A'
                                              ? Icons.flight_land
                                              : Icons.flight_takeoff,
                                          size: 32,
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.primaryAltarColor ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                        ),
                                        const SizedBox(
                                          width: 16.0,
                                        ),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Request Date',
                                              style: textSmall.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                              ),
                                            ),
                                            Text(
                                              (widget.airportServiceType ==
                                                          AirportServiceType
                                                              .airportPicknDrop
                                                      ? itemData.departureDate
                                                      : itemData
                                                          .arrivalOrDeparatureDate) ??
                                                  '',
                                              style: textBody.copyWith(),
                                            ),
                                          ],
                                        ),
                                        const Spacer(),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              'Status',
                                              style: textSmall.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                              ),
                                            ),
                                            Text(
                                              itemData.status ?? '',
                                              style: textBody.copyWith(
                                                  color: itemData.statusId ==
                                                              '1' ||
                                                          itemData.statusId ==
                                                              '2'
                                                      ? Colors.orangeAccent
                                                      : itemData.statusId == '3'
                                                          ? Colors.green
                                                          : Colors.red),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          width: 8.0,
                                        ),
                                        Visibility(
                                          visible: itemData.statusId == '1' ||
                                              itemData.statusId == '2',
                                          child: GestureDetector(
                                              onTap: () {
                                                selectReasonBottomSheet(
                                                    context, itemData);
                                              },
                                              child: Container(
                                                width: 60,
                                                height: 72,
                                                decoration: const BoxDecoration(
                                                  color: Colors
                                                      .red, // Change color based on condition
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topRight:
                                                              Radius.circular(
                                                                  8.0),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  8.0)),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    S.of(context).cancel,
                                                    style: textSmall.copyWith(
                                                        color: Colors.white),
                                                  ),
                                                ),
                                              )),
                                        )
                                      ],
                                    ),
                                  );
                                },
                              ),
                            )
                          : noDataFoundWidget(
                              context, data.globalResponse!.executionMessage!);
                    }, error: (error, stacktrace) {
                      return noDataFoundWidget(context, error.toString());
                    }, loading: () {
                      return Center(
                          child: Lottie.asset("assets/json/ic_mtb_loader.json",
                              height: 150.0));
                    })
                  ],
                ),
              ),
            ],
          )),
    );
  }

  //Select Cancel Reason Bottom Sheet
  Future<void> selectReasonBottomSheet(
      context, AirportRequestSummary itemData) async {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(bottomSheetCornerRadiusSize),
            topRight: Radius.circular(bottomSheetCornerRadiusSize),
          ),
        ),
        builder: (BuildContext bc) {
          return ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(bottomSheetCornerRadiusSize),
                topRight: Radius.circular(bottomSheetCornerRadiusSize)),
            child: Padding(
              padding: Platform.isAndroid
                  ? const EdgeInsets.only(bottom: 44)
                  : const EdgeInsets.only(bottom: 44),
              child: Container(
                // clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16))),
                child: Wrap(
                  children: <Widget>[
                    const BottomSheetTitle(
                      titleString: 'Select Cancel Reason',
                    ),
                    ListView.separated(
                      padding: EdgeInsets.zero,
                      itemCount: cancleReasonList.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(cancleReasonList[index]),
                          onTap: () async {
                            if (index == 2) {
                              Navigator.of(context).pop();
                              showReasonInputDialog(context, itemData.id ?? '');
                            } else {
                              Navigator.of(context).pop();
                              serviceCancelRequest(
                                  itemData.id ?? '', cancleReasonList[index]);
                            }
                          },
                        );
                      },
                      separatorBuilder: (context, index) {
                        return CustomDivider(
                          dividerColor: Colors.grey.shade300,
                          horizontalPadding: 16.0,
                        );
                      },
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }

  //Cancel Request Submission
  Future<void> serviceCancelRequest(
      String serviceId, String cancelReason) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader;
    try {
      if (context.mounted) {
        loader = AppHelper.overlayLoader(context);
        AppHelper.showLoader(context, loader);
      }

      CommonGlobalResponse cancelRequestResponse = await ref.read(
          airportServiceRequestCancelProvider(Tuple2(serviceId, cancelReason))
              .future);
      AppHelper.hideLoader(loader);
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, cancelRequestResponse.globalResponse!.executionMessage!);
      }
      // if (cancelRequestResponse.globalResponse!.isValid!) {
      // }
    } catch (e) {
      AppHelper.hideLoader(loader);
    }

    ref
        .read(isAirportRequestListRefreshProvider.notifier)
        .update((state) => state + 1);
  }

  //Other Reason Input Dialog
  void showReasonInputDialog(BuildContext context, String itemId) async {
    String reason = '';

    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Enter Reason'),
          content: TextField(
            decoration: const InputDecoration(
              hintText: 'Type your reason here...',
            ),
            onChanged: (value) {
              reason = value;
            },
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context)
                    .pop(); // Close the dialog without returning a value
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (reason.isEmpty) {
                  AppHelper.showSnackbar(context, 'Please enter reason');
                } else {
                  serviceCancelRequest(itemId, reason);
                }
              },
              child: const Text('Submit'),
            ),
          ],
        );
      },
    );
  }
}

//Airport Service Type
enum AirportServiceType {
  airportPicknDrop,
  airportMeetnGreet;
}
