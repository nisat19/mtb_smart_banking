/*
 * Created on Wed Jan 01 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/cheque_services/viewodels/cheque_sevice_viewmodel.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class TaxDeductionCertificateScreen extends ConsumerWidget {
  const TaxDeductionCertificateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountListProvider = ref.watch(ownAccountSummeryProvider('TDS'));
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
              extendedAppbar(context, 'Tax Deduction Certificate', false),
              Expanded(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'To Download TDS Certificate For Your Accounts, DPS & FDR Click On The Download Icon.',
                        style: textSmallBold.copyWith(
                            color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor?.withOpacity(0.5) ??
                                    Theme.of(context).colorScheme.primary),
                        softWrap: true,
                        textAlign: TextAlign.center, // Ensures the text wraps
                      ),
                    ),
                    Expanded(
                      child: accountListProvider.when(
                        loading: () {
                          return Center(
                              child: Lottie.asset(
                                  "assets/json/ic_mtb_loader.json",
                                  height: 150.0));
                        },
                        error: (error, stackTrace) {
                          return noDataFoundWidget(context, 'No Account Found');
                        },
                        data: (data) {
                          if (data != null &&
                              data.data != null &&
                              data.data!.isNotEmpty) {
                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: data.data!.length,
                              itemBuilder: (context, index) {
                                final item = data.data![index];
                                return Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 8.0, vertical: 4.0),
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
                                                item.accountName ?? '',
                                                style: textSmall.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                              ),
                                              Text(
                                                'Customer Code : ${item.customerCode}',
                                                style: textBodyBold,
                                              ),
                                            ],
                                          ),
                                        ),
                                        IconButton(
                                            onPressed: () {
                                              downloadAdvice(
                                                  context,
                                                  ref,
                                                  '${item.accountType}${item.accountNumber}',
                                                  'TDS');
                                            },
                                            icon: Icon(Icons.download,
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.primaryAltarColor ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary))
                                      ],
                                    ));
                              },
                            );
                          } else {
                            return noDataFoundWidget(context,
                                data!.globalResponse!.executionMessage!);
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
