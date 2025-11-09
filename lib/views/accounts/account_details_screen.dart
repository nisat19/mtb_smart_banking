/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/accounts/models/account_details_dom.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

// ignore: must_be_immutable
class AccountDetailsScreen extends ConsumerWidget {
  late AccountData selectedAccount;
  AccountDetailsScreen({super.key, required this.selectedAccount});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataListAsync =
        ref.watch(accountDetailsProvider(selectedAccount.accountNumber ?? ''));
    return dataListAsync.when(
      loading: () => builderLoader(MediaQuery.of(context).size.height,
          MediaQuery.of(context).size.width),
      error: (error, stackTrace) {
        return noDataFoundWidget(context, 'No Data Found');
      },
      data: (data) {
        if (data.globalResponse!.isValid! &&
            data.data != null &&
            data.data!.accountInfoDetailKeyValue != null) {
          List<AccountKeyValuePair> keyValueList = [];
          for (var keyPair in data.data!.keyValuePair!) {
            if (keyPair.keyValue != 'NA') {
              keyValueList.add(AccountKeyValuePair(
                  keyName: keyPair.keyName!.replaceAll('_', ' '),
                  keyValue: keyPair.keyValue));
            }
          }
          return Padding(
            padding: const EdgeInsets.fromLTRB(4.0, 0.0, 4.0, 4.0),
            child: Card(
              color: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.backgroundColor ??
                  Theme.of(context).colorScheme.primary,
              elevation: 0,
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: keyValueList.length,
                separatorBuilder: (BuildContext context, int index) {
                  return CustomDivider(
                      dividerColor: Colors.grey.shade300,
                      horizontalPadding: 8.0);
                },
                itemBuilder: (context, index) {
                  final item = keyValueList[index];
                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.keyName!,
                                style: textBody.copyWith(fontSize: 12.0),
                              ),
                              Text(
                                item.keyName!.contains('Download Advice') &&
                                        item.keyValue!.isNotEmpty &&
                                        item.keyValue != "NA"
                                    ? ""
                                    : item.keyValue!,
                                style: textBody.copyWith(
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                          if (item.keyName!.contains('Download Advice') &&
                              item.keyValue!.isNotEmpty &&
                              item.keyValue != "NA")
                            IconButton(
                                onPressed: () {
                                  downloadAdvice(
                                      context,
                                      ref,
                                      selectedAccount.accountNumber ?? '',
                                      item.keyValue!);
                                },
                                icon: Icon(Icons.download,
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.primaryAltarColor ??
                                        Theme.of(context).colorScheme.primary))
                        ]),
                  );
                },
              ),
            ),
          );
        } else {
          return noDataFoundWidget(
              context, data.globalResponse!.executionMessage!);
        }
      },
    );
  }

  //Download DPS Advice from server
  Future<void> downloadAdvice(
      context, WidgetRef ref, String accCardNo, String downloadType) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);

    AppHelper.showLoader(context, loader);

    DownloadReceiptReqData reqData = DownloadReceiptReqData(
        accountOrCardNo: accCardNo,
        downloadType: downloadType,
        fromDate: '',
        toDate: '',
        month: '',
        year: '');
    DownloadReceiptResDOM receiptResDOM =
        await ref.read(downloadAdviceProvider(reqData).future);

    AppHelper.hideLoader(loader);

    if (receiptResDOM.globalResponse!.isValid! && receiptResDOM.data != null) {
      AppHelper.launchURL(receiptResDOM.data!.sourceUrl ?? '');
    } else {
      AppHelper.handleExecutionFailed(context, receiptResDOM.globalResponse);
    }
  }
}
