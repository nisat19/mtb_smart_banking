/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/accounts/models/download_receipt_dom.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/accounts/widgets/month_year_selection_widget.dart';
import 'package:mtb_smart_banking/views/cheque_services/widgets/own_account_card_selection_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class StatementView extends ConsumerStatefulWidget {
  String type;
  StatementView({super.key, required this.type});

  @override
  ConsumerState<StatementView> createState() => _StatementViewState();
}

class _StatementViewState extends ConsumerState<StatementView>
    with AccountCardSelectionCallback, MonthYearSelectionCallback {
// Riverpod Variable Decleration
  final selectedAccCardTypeProvider = StateProvider((ref) => '');
  String fromDate = '';
  String toDate = '';
  String selectedAccCardNo = '';
  String statementMonth = '';
  String statementMonthId = '';
  String statementYear = '';
  @override
  Widget build(BuildContext context) {
    final selectedAccCardType = ref.watch(selectedAccCardTypeProvider);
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
            extendedAppbar(context, S.of(context).statement, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          OwnAccountCardSelectionWidget(
                              serviceType: 'STATEMENT', callback: this),
                          Visibility(
                            visible:
                                selectedAccCardType.toLowerCase() == 'card',
                            child: MonthYearSelectionWidget(
                              monthYearSelectionCallback: this,
                            ),
                          ),
                          Visibility(
                            visible:
                                selectedAccCardType.toLowerCase() == 'account',
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: Text(
                                          "From Date: ",
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        )),
                                        GestureDetector(
                                          onTap: () async {
                                            DateTime? pickedDate =
                                                await showDatePicker(
                                              context: context,
                                              initialDate: DateTime.now(),
                                              firstDate: DateTime(1900),
                                              lastDate: DateTime.now(),
                                              builder: (BuildContext context,
                                                  Widget? child) {
                                                return Theme(
                                                  data: ThemeData(
                                                      primaryColor:
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      colorScheme:
                                                          ColorScheme.light(
                                                              primary: Theme.of(
                                                                      context)
                                                                  .colorScheme
                                                                  .primary),
                                                      buttonTheme:
                                                          const ButtonThemeData(
                                                              textTheme:
                                                                  ButtonTextTheme
                                                                      .primary)),
                                                  child:
                                                      child ?? const Text(''),
                                                );
                                              },
                                            );
                                            if (pickedDate != null) {
                                              String formattedDate = DateFormat(
                                                      'dd-MM-yyyy', "en_US")
                                                  .format(pickedDate);

                                              setState(() {
                                                fromDate = formattedDate;
                                              });
                                            } else {
                                              if (context.mounted) {
                                                showCustomSnackBar(context,
                                                    S.of(context).noDatePicked);
                                              }
                                            }
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: AppColor.platinumGray,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0)),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    fromDate.isEmpty
                                                        ? 'Select Date'
                                                        : fromDate,
                                                    style: textBody.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary),
                                                  ),
                                                  SizedBox(
                                                    width: minHeight,
                                                  ),
                                                  Icon(
                                                      FontAwesomeIcons.calendar,
                                                      size: 16,
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.primaryAltarColor ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary)
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: Text(
                                          "To Date: ",
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        )),
                                        GestureDetector(
                                          onTap: () async {
                                            DateTime? pickedDate =
                                                await showDatePicker(
                                              context: context,
                                              initialDate: DateTime.now(),
                                              firstDate: DateTime(1900),
                                              lastDate: DateTime.now(),
                                              builder: (BuildContext context,
                                                  Widget? child) {
                                                return Theme(
                                                  data: ThemeData(
                                                      primaryColor:
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      colorScheme:
                                                          ColorScheme.light(
                                                              primary: Theme.of(
                                                                      context)
                                                                  .colorScheme
                                                                  .primary),
                                                      buttonTheme:
                                                          const ButtonThemeData(
                                                              textTheme:
                                                                  ButtonTextTheme
                                                                      .primary)),
                                                  child:
                                                      child ?? const Text(''),
                                                );
                                              },
                                            );
                                            if (pickedDate != null) {
                                              String formattedDate = DateFormat(
                                                      'dd-MM-yyyy', "en_US")
                                                  .format(pickedDate);

                                              setState(() {
                                                toDate = formattedDate;
                                              });
                                            } else {
                                              if (context.mounted) {
                                                showCustomSnackBar(context,
                                                    S.of(context).noDatePicked);
                                              }
                                            }
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                  color: AppColor.platinumGray,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8.0)),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    toDate.isEmpty
                                                        ? 'Select Date'
                                                        : toDate,
                                                    style: textBody.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary),
                                                  ),
                                                  SizedBox(
                                                    width: minHeight,
                                                  ),
                                                  Icon(
                                                    FontAwesomeIcons.calendar,
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.primaryAltarColor ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary,
                                                    size: 16,
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: minHeight,
                          ),
                          // Padding(
                          //   padding: const EdgeInsets.all(8.0),
                          //   child: widgetTitleBold(context, "Note"),
                          // ),
                          // const Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: 8.0),
                          //   child: Text(
                          //     "Please use last 4 digits of your account or card number to open statement",
                          //     style: textBody,
                          //   ),
                          // )
                        ],
                      ),
                    ),
                  ),
                  CustomButton(
                      text: S.of(context).donwload,
                      onPressed: selectedAccCardNo.isNotEmpty
                          ? () {
                              downloadStatement(
                                  selectedAccCardNo,
                                  selectedAccCardType.toLowerCase() == 'account'
                                      ? 'AccountStatement'
                                      : 'CardStatement',
                                  fromDate,
                                  toDate,
                                  statementMonthId,
                                  statementYear);
                            }
                          : null)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> downloadStatement(String accCardNo, String downloadType,
      String fromDate, String toDate, String month, String year) async {
    if (selectedAccCardNo.isEmpty) {
      showCustomSnackBar(context, 'Select Acc/Card', isError: true);
      return;
    }
    if (ref.read(selectedAccCardTypeProvider).toLowerCase() == 'account' &&
        (fromDate.isEmpty || toDate.isEmpty)) {
      showCustomSnackBar(context, 'Select Statement Date', isError: true);
      return;
    }
    if (ref.read(selectedAccCardTypeProvider).toLowerCase() == 'card' &&
        (month.isEmpty || year.isEmpty)) {
      showCustomSnackBar(context, 'Select Statement Month & Year',
          isError: true);
      return;
    }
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
        month: month,
        year: year);
    DownloadReceiptResDOM receiptResDOM =
        await ref.read(downloadAdviceProvider(reqData).future);

    AppHelper.hideLoader(loader);

    if (receiptResDOM.globalResponse!.isValid! && receiptResDOM.data != null) {
      AppHelper.launchURL(receiptResDOM.data!.sourceUrl ?? '');
    } else {
      AppHelper.handleExecutionFailed(context, receiptResDOM.globalResponse);
    }
  }

  @override
  void isMonthSelection(String monthName, String monthId) {
    statementMonth = monthName;
    statementMonthId = monthId;
  }

  @override
  void isYearSelection(String yearName, String yearId) {
    statementYear = yearName;
  }

  @override
  void onAccountCardSelection(
      String accountCardNo, String accountCard, String? cardAccountNum) {
    ref.read(selectedAccCardTypeProvider.notifier).state = accountCard;
    selectedAccCardNo = accountCardNo;
  }
}
