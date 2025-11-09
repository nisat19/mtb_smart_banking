/*
 * Created on Sun Nov 22 2024
 *
 * Author Name : Nadia Akbar Tumpa
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/cheque_services/model/cheque_leaf_list_dom.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class ChequebookLeafDetails extends ConsumerStatefulWidget {
  Tuple2<String, String> checquebookInfo;

  ChequebookLeafDetails({super.key, required this.checquebookInfo});
  @override
  ConsumerState<ChequebookLeafDetails> createState() =>
      _ChequebookLeafDetails();
}

class _ChequebookLeafDetails extends ConsumerState<ChequebookLeafDetails> {
  late Future<List<ChequeBookLeafDetails>> _futureLeafDetails;
  String appSignature = "";

  List<ChequeBookLeafDetails> chequeBookLeafList = [];
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {});

    if (Platform.isAndroid) {
      getSignature();
    }
    _futureLeafDetails = fetchChequebookDetails(context);
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();
    appSignature = signature;
  }

  //Get Chequebooks Leaf List
  Future<List<ChequeBookLeafDetails>> fetchChequebookDetails(context) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return [];
    }
    //late OverlayEntry loader = AppHelper.overlayLoader(context);
    // AppHelper.showLoader(context, loader);
    final chequeResponse = await ref.read(accountChequeLeafListProvider(Tuple2(
            widget.checquebookInfo.item1,
            widget.checquebookInfo
                .item2)) //selectedAccCardType, selectedAccCardChequebook
        .future);
    //AppHelper.hideLoader(loader);
    if (chequeResponse.globalResponse!.isValid! &&
        chequeResponse.data != null) {
      chequeBookLeafList.clear();
      chequeBookLeafList.addAll(chequeResponse.data!.chequeBookLeafDetails!);
      return chequeBookLeafList;
    } else {
      showCustomSnackBar(context,
          await chequeResponse.globalResponse!.executionMessage!.decrypted(),
          isError: true);
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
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
                  context, S.of(context).cheque_book_leaf_details, false),
              Expanded(
                child: FutureBuilder<List<ChequeBookLeafDetails>>(
                  future: _futureLeafDetails,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                          child: Lottie.asset("assets/json/ic_mtb_loader.json",
                              height: 150.0));
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(S.of(context).failed_load_info),
                      );
                    } else if (snapshot.hasData && snapshot.data!.isEmpty) {
                      return Center(
                        child: Text(S.of(context).no_cheque_leaf_details_found),
                      );
                    } else if (snapshot.hasData) {
                      final leafDetails = snapshot.data!;
                      return Column(
                        children: [
                          Expanded(
                            child: ListView.builder(
                              itemCount: leafDetails.length,
                              padding: const EdgeInsets.all(8.0),
                              itemBuilder: (context, index) {
                                final item = leafDetails[index];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 8.0),
                                  child: Container(
                                    padding: const EdgeInsets.all(0.0),
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion()
                                        .copyWith(
                                          color: item.status == 'Used'
                                              ? Colors.red
                                              : Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.primaryAltarColor,
                                        ),
                                    child: Padding(
                                      padding:
                                          const EdgeInsets.only(left: 12.0),
                                      child: Container(
                                        decoration: CustomStyle.of(context)
                                            .getCBoxdecortion(),
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'No: ${item.leafNumber}',
                                                    style: textBodyBold,
                                                  ),
                                                  Text(
                                                    'Amount: ${item.chequeAmount}',
                                                    style: textSmall.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Column(
                                              children: [
                                                Text(
                                                  item.status!,
                                                  style: textBodyBold.copyWith(
                                                    color: item.status == 'Used'
                                                        ? Colors.red
                                                        : Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.primaryAltarColor ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary,
                                                  ),
                                                ),
                                                Text(
                                                  'Date: ${item.paymentDate}',
                                                  style: textSmall.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    } else {
                      return Center(
                        child: Text(S.of(context).failed_load_info),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ));
  }
}
