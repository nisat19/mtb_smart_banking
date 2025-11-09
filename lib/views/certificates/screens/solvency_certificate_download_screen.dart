/*
 * Created on Mon Jan 06 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/accounts/models/account_transaction_dom.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/certificates/view_model/sanchayapatra_view_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

class SolvencyCertificateDownloadScreen extends ConsumerWidget {
  const SolvencyCertificateDownloadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataListAsync = ref.watch(existingSolvencyListProvider);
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
              extendedAppbar(context, 'Solvency Certificate', false),
              Expanded(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed('/SolvencyCertificateNewDownloadScreen');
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
                                    .withOpacity(0.5)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add,
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            Text('New Download',
                                style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.textPrimary ??
                                        Theme.of(context).colorScheme.primary))
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: dataListAsync.when(
                        loading: () => builderLoader(
                            MediaQuery.of(context).size.height,
                            MediaQuery.of(context).size.width),
                        error: (error, stackTrace) {
                          return noDataFoundWidget(context, 'No Data Found');
                        },
                        data: (data) {
                          if (data.globalResponse!.isValid! &&
                              data.data != null && data.data!.isNotEmpty) {
                            return Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(4.0, 0.0, 4.0, 4.0),
                              child: Card(
                                elevation: 1,
                                child: ListView.separated(
                                  padding: EdgeInsets.zero,
                                  itemCount: data.data!.length,
                                  separatorBuilder:
                                      (BuildContext context, int index) {
                                    return CustomDivider(
                                      dividerColor: Colors.grey.shade300,
                                      horizontalPadding: 8.0,
                                      verticalPadding: 8.0,
                                    );
                                  },
                                  itemBuilder: (context, index) {
                                    final item = data.data![index];
                                    return transactionCard(item, true, context);
                                  },
                                ),
                              ),
                            );
                          } else {
                            return noDataFoundWidget(context,
                                data.globalResponse!.executionMessage!);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Widget transactionCard(
      AccountTransactionResData item, bool showDivider, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.narration!,
                  style: textBody.copyWith(fontSize: 14),
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(item.transactionDate!,
                    style: textSmall.copyWith(color: Colors.black))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  AppHelper.getCurrencyFormatedText(
                      double.parse(item.transactionType!.toUpperCase() == "DR"
                          ? item.withdrawl!
                          : item.deposit!),
                      item.currency!.toUpperCase()),
                  style: textBodyBold,
                ),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    Text(
                        item.transactionType == "Cr" ||
                                item.transactionType == "CR"
                            ? "Deposit"
                            : "Withdraw",
                        style: textSmall.copyWith(
                            fontWeight: FontWeight.w600,
                            color: item.transactionType == "Cr" ||
                                    item.transactionType == "CR"
                                ? Colors.green
                                : Colors.red)),
                    const SizedBox(
                      width: 4,
                    ),
                    AppHelper.of(context).getNetworkImage(item.icon ?? '')
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  //Download TDS from server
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
      receiptResDOM.data!.sourceUrl == null ||
              receiptResDOM.data!.sourceUrl!.isEmpty
          ? null
          : AppHelper.launchURL(receiptResDOM.data!.sourceUrl ?? '');
    } else {
      AppHelper.handleExecutionFailed(context, receiptResDOM.globalResponse);
    }
  }
}
