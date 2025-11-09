/*
 * Updated on Thu Oct 24 2024
 *
 * Updated by Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/history/models/history_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/view_model/pension_scheme_view_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class HistoryList extends ConsumerStatefulWidget {
  String beneficiaryFor;
  HistoryList({super.key, required this.beneficiaryFor});

  @override
  ConsumerState<HistoryList> createState() => _HistoryListState();
}

class _HistoryListState extends ConsumerState<HistoryList> {
  @override
  Widget build(BuildContext context) {
    final historyData =
        ref.watch(getListHistoryProvider(widget.beneficiaryFor));

    return Container(
        height: double.infinity,
        padding: const EdgeInsets.all(8.0),
        child: historyData.when(data: (data) {
          return data.globalResponse != null &&
                  data.globalResponse!.isValid! &&
                  data.data != null &&
                  data.data!.isNotEmpty
              ? ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: data.data!.length,
                  itemBuilder: (context, i) => beneficiaryItem(data.data![i]))
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppHelper.of(context).emptyView(),
                    Text(S.of(context).no_history)
                  ],
                );
        }, error: (Object error, StackTrace stackTrace) {
          return Text(S.of(context).failed_load_info);
        }, loading: () {
          return Center(
              child: Lottie.asset("assets/json/ic_mtb_loader.json",
                  height: 150.0));
        }));
  }

  Widget beneficiaryItem(CommonHistoryRespData data) {
    Codec<String, String> stringToBase64 = utf8.fuse(base64);

    try {
      if (data.beneficiaryImage != null) {
        if (!data.beneficiaryImage!.contains('https:')) {
          data.beneficiaryImage = stringToBase64.decode(data.beneficiaryImage!);
        }
      } else {
        data.beneficiaryImage = "";
      }
    } catch (_) {}

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: CustomStyle.of(context).getCBoxdecortion(),
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: data.beneficiaryImage != null
                  ? data.beneficiaryImage!.contains("http")
                      ? FadeInImage.assetNetwork(
                          placeholder: 'assets/gif/spinner.gif',
                          placeholderFit: BoxFit.scaleDown,
                          image: data.beneficiaryImage!,
                          width: minHeight * 3,
                          height: minHeight * 3,
                          fit: BoxFit.cover,
                          imageErrorBuilder: (context, error, stackTrace) =>
                              const AddImageWidget())
                      : Image.memory(base64Decode(data.beneficiaryImage!),
                          width: minHeight * 3,
                          height: minHeight * 3,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              SvgPicture.asset(
                                "assets/svg/profile_pic.svg",
                                width: 40,
                                height: 40,
                                fit: BoxFit.cover,
                                color: Theme.of(context).colorScheme.secondary,
                              ))
                  : SvgPicture.asset(
                      "assets/svg/profile_pic.svg",
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
            ),
            SizedBox(
              width: minHeight,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.beneficiaryName!.trim(),
                    style: textBody.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  ),
                  SizedBox(
                    height: minHeight / 2,
                  ),
                  Text(
                    data.transactionDate!,
                    style: textSmall.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                  ),
                  SizedBox(
                    height: minHeight / 2,
                  ),
                  Wrap(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Source: ",
                        style: textSmallBold,
                      ),
                      SizedBox(
                        height: minHeight / 2,
                      ),
                      Text(
                        data.fromAccountNo!,
                        style: textSmall.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary),
                      ),
                      SizedBox(
                        width: minHeight / 2,
                      ),
                      FadeInImage.assetNetwork(
                          placeholder: 'assets/gif/spinner.gif',
                          placeholderFit: BoxFit.scaleDown,
                          image: data.bankImage!,
                          width: 20,
                          height: 20,
                          imageErrorBuilder: (context, url, error) => Icon(
                                Icons.error,
                                size: 20,
                                color: Theme.of(context).colorScheme.secondary,
                              ))
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  AppHelper.getCurrencyFormatedText(
                      double.parse(data.totalAmount!), data.currency!),
                  style: textBodyBold,
                ),
                SizedBox(
                  height: minHeight,
                ),
                InkWell(
                  onTap: () {
                    getReceipt(data.transactionId ?? '');
                  },
                  child: Container(
                    decoration: CustomStyle.of(context)
                        .getCBoxdecortion()
                        .copyWith(color: Theme.of(context).colorScheme.primary),
                    padding: const EdgeInsets.all(8.0),
                    child: const Row(
                      children: [
                        // Text(
                        //   'Receipt',
                        //   style: textSmall.copyWith(color: Colors.white),
                        // ),
                        // SizedBox(
                        //   width: 5,
                        // ),
                        Icon(
                          Icons.download,
                          color: Colors.white,
                          size: 16.0,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  //Download Receipt api calling by Arifur Rahaman
  Future<void> getReceipt(String transId) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    ReceiptDownloadRes? downloadRes = await ref.read(
        feesDownloadInvoiceProvider(
                ReceiptDownloadData(type: 'Bill', transactionId: transId))
            .future);

    AppHelper.hideLoader(loader);

    if (downloadRes != null) {
      AppHelper.launchURL(downloadRes.data!.sourceUrl!);
    } else {
// ignore: use_build_context_synchronously
      showCustomSnackBar(context, S.of(context).failed_report_download);
    }
    //showCustomSnackBar(context, S.of(context).not_available);
  }
}