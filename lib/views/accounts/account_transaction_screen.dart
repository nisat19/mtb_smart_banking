/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/accounts/bottom_sheet/account_statement_bottomsheet.dart';
import 'package:mtb_smart_banking/views/accounts/models/account_transaction_dom.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class AccountTransactionScreen extends ConsumerStatefulWidget {
  late AccountData selectedAccount;
  AccountTransactionScreen({super.key, required this.selectedAccount});

  @override
  ConsumerState<AccountTransactionScreen> createState() =>
      _AccountTransactionScreenState();
}

class _AccountTransactionScreenState
    extends ConsumerState<AccountTransactionScreen>
    implements AccountStatementButtonCallback {
  //final accNo = StateProvider((ref) => '');
  final fromDate = StateProvider((ref) => '');
  final toDate = StateProvider((ref) => '');
  @override
  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      //initDataSet();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final accNumber =
        widget.selectedAccount.accountNumber ?? ''; //ref.watch(accNo);
    final fromDate = ref.watch(this.fromDate);
    final toDate = ref.watch(this.toDate);
    final dataListAsync = ref
        .watch(accountTransactionProvider(Tuple3(accNumber, fromDate, toDate)));
    return Column(
      children: [
        Expanded(
          child: dataListAsync.when(
            loading: () => builderLoader(MediaQuery.of(context).size.height,
                MediaQuery.of(context).size.width),
            error: (error, stackTrace) {
              return noDataFoundWidget(context, 'No Data Found');
            },
            data: (data) {
              if (data.globalResponse!.isValid! && data.data != null) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(4.0, 0.0, 4.0, 4.0),
                  child: Card(
                    color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.backgroundColor,
                    elevation: 1,
                    child: ListView.separated(
                      padding: EdgeInsets.zero,
                      itemCount: data.data!.length,
                      separatorBuilder: (BuildContext context, int index) {
                        return CustomDivider(
                          dividerColor: Colors.grey.shade300,
                          horizontalPadding: 8.0,
                          verticalPadding: 8.0,
                        );
                      },
                      itemBuilder: (context, index) {
                        final item = data.data![index];
                        return transactionCard(item, true);
                      },
                    ),
                  ),
                );
              } else {
                return noDataFoundWidget(
                    context, data.globalResponse!.executionMessage!);
              }
            },
          ),
        ),
        CustomButton(
          onPressed: () async {
            accountStatementBottomSheet(context);
          },
          text: S.of(context).account_statement,
        ),
      ],
    );
  }

  Widget transactionCard(AccountTransactionResData item, bool showDivider) {
    return Container(
      color: Colors.transparent,
      child: Padding(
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
                  Text(
                    item.transactionDate!,
                    style: textSmall.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary,
                    ),
                  )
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
                                  ? Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor
                                  : Colors.red)),
                      const SizedBox(
                        width: 4,
                      ),
                      Icon(
                        item.transactionType == "Cr" ||
                                item.transactionType == "CR"
                            ? FontAwesomeIcons.arrowDownLong
                            : FontAwesomeIcons.arrowUpLong,
                        size: 10,
                        color: item.transactionType == "Cr" ||
                                item.transactionType == "CR"
                            ? Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary
                            : Colors.red,
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  //Account Statement Bottom Sheet
  Future<void> accountStatementBottomSheet(context) async {
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        builder: (BuildContext bc) {
          return AccountStatementBottomSheetWidget(this);
        }).whenComplete(() {
      ref.read(calenderFromDate.notifier).state = '';
      ref.read(calenderToDate.notifier).state = '';
    });
  }

  @override
  void onDownloadPressed(String fromDate, String toDate) {
    log('Selected Date Download  $fromDate : $toDate');
    Navigator.of(context).pop();
    downloadStatement(widget.selectedAccount.accountNumber!, 'AccountStatement',
        fromDate, toDate);
  }

  @override
  void onViewPressed(String fromDate, String toDate) {
    log('Selected Date View  $fromDate : $toDate');
    Navigator.of(context).pop();
    ref.read(this.fromDate.notifier).state = fromDate;
    ref.read(this.toDate.notifier).state = toDate;
  }

  //Download Statement from service
  Future<void> downloadStatement(String accCardNo, String downloadType,
      String fromDate, String toDate) async {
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
        fromDate: fromDate,
        toDate: toDate,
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

  // void initDataSet() {
  //   ref.read(accNo.notifier).state = widget.selectedAccount.accountNumber ?? '';
  // }
}
