/*
 * Created on Mon Jun 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/custom_selector.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/pension_scheme/model/history_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/model/pension_scheme_model.dart';
import 'package:mtb_smart_banking/views/pension_scheme/pension_schema_payment.dart';
import 'package:mtb_smart_banking/views/pension_scheme/view_model/pension_scheme_view_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_get_bill_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_detail_req.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/OwnAccountCardTransfer.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

class PensionSchemeGetBill extends ConsumerStatefulWidget {
  const PensionSchemeGetBill({super.key});

  @override
  ConsumerState<PensionSchemeGetBill> createState() =>
      _PensionSchemeGetBillState();
}

class _PensionSchemeGetBillState extends ConsumerState<PensionSchemeGetBill> {
  final List<Map<String, dynamic>> _dataArray = [];
  final List<String> keyAry = [];
  final _formKey = GlobalKey<FormState>();

  late OverlayEntry loader;
  bool isFormLoaded = false;
  final nidController = TextEditingController();
  int sourceType = 1;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final historyData = ref.watch(getTransferPaymentHistoryProvider('PENSION'));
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
            extendedAppbar(context, S.of(context).pension_scheme, false),
            Expanded(
              child: Form(
                key: _formKey,
                onChanged: () => setState(() => isFormLoaded =
                    _formKey.currentState != null &&
                        _formKey.currentState!.validate()),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: SvgPicture.asset(
                                    "assets/svg/ic_pension_scheme_logo.svg"),
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              CustomSelector(
                                labelText: S.of(context).select_type,
                                selectedIndex: 1,
                                items: [
                                  DropdownMenuItem(
                                    value: 0,
                                    child: Text(
                                      S.of(context).nation_id,
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                    ),
                                  ),
                                  DropdownMenuItem(
                                    value: 1,
                                    child: Text(
                                      S.of(context).pension_scheme_id,
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                    ),
                                  ),
                                ],
                                validator: (input) => input == null
                                    ? S.of(context).fieldShouldNotBeEmpty
                                    : null,
                                onChanged: (value) {
                                  setState(() {
                                    sourceType = value!;
                                  });
                                },
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              FormFieldStyle(
                                label: sourceType == 0
                                    ? S.of(context).enter_nation_id
                                    : S.of(context).enter_pension_scheme,
                                hint: "",
                                controller: nidController,
                                textInputType: TextInputType.text,
                                hasBottomBorder: true,
                                contentPadding: 0,
                                validator: (input) {
                                  if (input!.isEmpty) {
                                    return S.of(context).fieldShouldNotBeEmpty;
                                  } else {
                                    return null;
                                  }
                                },
                                onChanged: (value) {},
                              ),
                              SizedBox(
                                height: minHeight,
                              ),
                              historyData.when(data: (data) {
                                if (data.globalResponse!.isValid! &&
                                    data.data != null &&
                                    data.data!.isNotEmpty) {
                                  return Flexible(
                                    child: ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        HistoryResponseData singleData =
                                            data.data![index];
                                        return InkWell(
                                          onTap: () {
                                            nidController.text =
                                                (singleData.crAccountNo ?? '')
                                                    .trim();
                                          },
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                      'PID/NID : ${singleData.crAccountNo}',
                                                      style: textBody.copyWith(
                                                          fontSize: 12.0,
                                                          fontWeight:
                                                              FontWeight.bold)),
                                                  Text(
                                                    AppHelper.getCurrencyFormatedText(
                                                        double.parse(
                                                            singleData.amount ??
                                                                '0'),
                                                        singleData
                                                                .paymnetCurrency ??
                                                            S
                                                                .of(context)
                                                                .currency_bdt),
                                                    style: textBody.copyWith(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                                  )
                                                ],
                                              ),
                                              Text(
                                                  'Debit A/c : ${singleData.drAccountNo}',
                                                  style: textBody.copyWith(
                                                      fontSize: 12.0)),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                        'Payment Date : ${singleData.transactionDate}',
                                                        style:
                                                            textBody.copyWith(
                                                                fontSize:
                                                                    12.0)),
                                                  ),
                                                  IconMiniButton(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                                    icon: Icons.download,
                                                    radius: 8.0,
                                                    onPressed: () {
                                                      getReceipt(singleData
                                                              .transactionId ??
                                                          '');
                                                    },
                                                  )
                                                ],
                                              ),
                                              Visibility(
                                                visible:
                                                    data.data!.length - 1 !=
                                                        index,
                                                child: CustomDivider(
                                                  dividerColor:
                                                      Colors.grey.shade300,
                                                  horizontalPadding: 0,
                                                  verticalPadding: 8,
                                                ),
                                              )
                                            ],
                                          ),
                                        );
                                      },
                                      itemCount: data.data!.length,
                                    ),
                                  );
                                } else {
                                  return noDataFoundWidget(
                                    context,
                                    'No History Found',
                                  );
                                }
                              }, error: (Object error, StackTrace stackTrace) {
                                return noDataFoundWidget(
                                  context,
                                  'No History Found',
                                );
                              }, loading: () {
                                return Center(
                                    child: Lottie.asset(
                                        "assets/json/ic_mtb_loader.json",
                                        height: 150.0));
                              })
                            ],
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: S.of(context).cancel,
                            isDefault: false,
                            onPressed: () async {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                '/DashboardView',
                                (Route<dynamic> route) => false,
                              );
                            },
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            onPressed: isFormLoaded
                                ? () {
                                    submitForm();
                                  }
                                : null,
                            text: S.of(context).next,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Download Receipt api calling
  Future<void> getReceipt(String transId) async {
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

  Future<void> submitForm() async {
    AppHelper.unfocus();
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }
    AppHelper.showLoader(context, loader);

    Map<String, String> model = {};
    String billNo = await nidController.text.encrypted();
    String encServiceType = await "PENSION".encrypted();
    String paymentType =
        sourceType == 0 ? await 'NID'.encrypted() : await 'PID'.encrypted();

    GetBillResModel response = await ref.read(
        getBillProvider(Tuple4(model, billNo, encServiceType, paymentType))
            .future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse!.isValid! && response.data != null) {
      BillResData billResData = response.data!;
      var totalBill =
          billResData.installmentAmount.toString().toDoubleWithTwoDecimals() +
              billResData.totalDueInstallmentAmount
                  .toString()
                  .toDoubleWithTwoDecimals();
      GetBillData billData = GetBillData(
          totalAmount: totalBill.toString(),
          isPartialAmount: false,
          details: [
            Details(
                fieldName: 'payablePerInstallment',
                label: 'Payable Per Installment Amount',
                value: double.parse(billResData.payablePerInstallment ?? '0')
                    .getCurrencyFormatedText()),
            Details(
                fieldName: 'installment',
                label: 'Installment Amount',
                value: double.parse(billResData.installmentAmount ?? '0')
                    .getCurrencyFormatedText()),
            Details(
                fieldName: 'dueInstallment',
                label: 'Due Installment',
                value: billResData.totalDueInstallmentCount),
            Details(
                fieldName: 'dueInstallmentAmount',
                label: 'Due Installment Amount',
                value:
                    double.parse(billResData.totalDueInstallmentAmount ?? '0')
                        .getCurrencyFormatedText()),
            Details(
                fieldName: 'pid',
                label: 'Pension Scheme ID',
                value: billResData.pid),
            Details(
                fieldName: 'schemeName',
                label: 'Scheme Name',
                value: billResData.schemeName),
            Details(
                fieldName: 'pensionHolderName',
                label: 'Holder Name',
                value: billResData.pensionHolderName),
          ]);

      final totalFees = double.parse(billResData.totalFineAmount ?? '0');
      if (totalFees > 0) {
        billData.details!.add(Details(
            fieldName: 'totalFine',
            label: 'Total Fine',
            value: totalFees.toString()));
      }
      ref.read(pensionData.notifier).state = billData;
      ref.read(pensionBillData.notifier).state = billResData;
      ref.read(otpGenParamState.notifier).state = OTPGenParams(
          purpose: OTPPurposeTypeIdConstants.pensionSchemaOtpPurpose,
          oTPId: OTPPurposeTypeIdConstants.pensionSchemaOtpID.toString());
      ref.read(toolbarTitleState.notifier).state =
          S.of(context).pension_scheme_payment;
      ref.read(transactionsTypeState.notifier).state = 'PENSION';
      Navigator.of(context).pushNamed('/PensionSchemaPaymentScreen');
    } else {
      // ignore: use_build_context_synchronously
      showCustomSnackBar(
          context, await response.globalResponse!.executionMessage!.decrypted(),
          isError: true);
    }
  }
}
