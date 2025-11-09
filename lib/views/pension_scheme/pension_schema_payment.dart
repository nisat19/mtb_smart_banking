/*
 * Created on Mon Jun 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/pension_scheme/model/pension_scheme_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_get_bill_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_payment_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

//Global State Provider for this screen
final pensionData = StateProvider((ref) => GetBillData());
final pensionBillData = StateProvider((ref) => BillResData());

// ignore: must_be_immutable
class PensionSchemaPaymentScreen extends ConsumerStatefulWidget {
  const PensionSchemaPaymentScreen({super.key});

  @override
  ConsumerState<PensionSchemaPaymentScreen> createState() =>
      _PensionSchemaPaymentScreenState();
}

class _PensionSchemaPaymentScreenState
    extends ConsumerState<PensionSchemaPaymentScreen>
    implements SourceDestinationCallbacks, OTPInputWidgetCallback {
  String sourceType = '';
  String acOrCardNo = '';
  double acOrCardBalance = 0;
  late OverlayEntry loader;
  late String paymentAmount = '0';
  PaymentResult paymentResult = PaymentResult();

  final pensionSchemaInstallmentCount = StateProvider((ref) => 0);
  final pensionSchemaFinalAmount = StateProvider((ref) => 0.0);
  final pensionSchemeTotalInstallmentCountWithDue = StateProvider((ref) => 0);
  final pensionSchemePaymentBtnEnableState = StateProvider((ref) => false);
  String userOtpRefCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
      calculatePensionAmount();
      initMaxInstallValue();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final pData = ref.watch(pensionData);
    //final pRData = ref.watch(pensionBillData);
    final amountToPay = ref.watch(pensionSchemaFinalAmount);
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
                context, S.of(context).pension_scheme_payment, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                      child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          SourceDestinationAccountCardSelectionWidget(
                            sourceOrDestination: SourceOrDestination.source,
                            sourceDestinationCallbacks: this,
                            transactionType: 'PENSION',
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Wrap(
                              children: [
                                Container(
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      IconButton(
                                          onPressed: ref.watch(
                                                      pensionSchemaInstallmentCount) >
                                                  0
                                              ? () {
                                                  ref
                                                      .read(
                                                          pensionSchemaInstallmentCount
                                                              .notifier)
                                                      .state = ref.read(
                                                          pensionSchemaInstallmentCount) -
                                                      1;

                                                  ref
                                                      .read(
                                                          pensionSchemeTotalInstallmentCountWithDue
                                                              .notifier)
                                                      .state = ref.read(
                                                          pensionSchemeTotalInstallmentCountWithDue) -
                                                      1;
                                                  calculatePensionAmount();
                                                }
                                              : null,
                                          icon: const Icon(Icons.remove)),
                                      Expanded(
                                        child: Text(
                                          'Installment No ${ref.watch(pensionSchemeTotalInstallmentCountWithDue)}', //pensionSchemaInstallmentCount
                                          textAlign: TextAlign.center,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      ),
                                      IconButton(
                                          onPressed: ref.watch(
                                                      pensionSchemeTotalInstallmentCountWithDue) <
                                                  12
                                              ? () {
                                                  ref
                                                      .read(
                                                          pensionSchemaInstallmentCount
                                                              .notifier)
                                                      .state = ref.read(
                                                          pensionSchemaInstallmentCount) +
                                                      1;

                                                  ref
                                                      .read(
                                                          pensionSchemeTotalInstallmentCountWithDue
                                                              .notifier)
                                                      .state = ref.read(
                                                          pensionSchemeTotalInstallmentCountWithDue) +
                                                      1;
                                                  log('Total Installment count : ${ref.read(pensionSchemeTotalInstallmentCountWithDue)}');
                                                  calculatePensionAmount();
                                                }
                                              : null,
                                          icon: Icon(Icons.add,
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary))
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration:
                                  CustomStyle.of(context).getCBoxdecortion(),
                              child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            S.of(context).total_amount,
                                            style: textBody.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                          Text(
                                            AppHelper.getCurrencyFormatedText(
                                                amountToPay,
                                                ref
                                                        .read(pensionBillData)
                                                        .currency ??
                                                    S.of(context).currency_bdt),
                                            style: textLarge.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          )
                                        ],
                                      ),
                                      const Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 8),
                                        child: Divider(
                                          color: Colors.grey,
                                        ),
                                      ),
                                      processData(pData),
                                    ],
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: S.of(context).cancel,
                          isDefault: false,
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                      Expanded(
                        child: CustomButton(
                          onPressed:
                              ref.watch(pensionSchemePaymentBtnEnableState)
                                  ? () {
                                      submitForm();
                                    }
                                  : null,
                          text: S.of(context).payment,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void calculatePensionAmount() {
    var installmentAmount = ref.read(pensionBillData).payablePerInstallment;
    var installmentCount = ref.read(pensionSchemaInstallmentCount);

    var totalInstallmentAmount =
        double.parse(installmentAmount ?? '0') * installmentCount;

    ref.read(pensionSchemaFinalAmount.notifier).state = totalInstallmentAmount +
        double.parse(
            ref.read(pensionBillData).totalDueInstallmentAmount ?? '0') +
        double.parse(ref.read(pensionBillData).totalFineAmount ?? '0');

    paymentAmount = ref.read(pensionSchemaFinalAmount).toString();

    updateTransferBtnEnableState();
  }

  void initMaxInstallValue() {
    ref.read(pensionSchemeTotalInstallmentCountWithDue.notifier).state = ref
            .read(pensionSchemeTotalInstallmentCountWithDue) +
        int.parse(ref.read(pensionBillData).totalDueInstallmentCount ?? '0');
  }

  Widget processData(GetBillData data) {
    return data.details != null
        ? Column(
            children: List.generate(data.details!.length, (i) {
              return Wrap(
                children: [
                  Row(
                    children: [
                      Text(data.details![i].label!),
                      Expanded(
                        child: Text(
                          textAlign: TextAlign.end,
                          data.details![i].value ?? "",
                          style: textBody.copyWith(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary),
                        ),
                      )
                    ],
                  ),
                  if (i != data.details!.length - 1)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Divider(
                        color: Colors.grey,
                      ),
                    )
                ],
              );
            }),
          )
        : Container();
  }

  Future<void> submitForm() async {
    AppHelper.unfocus();
    final billData = ref.read(pensionBillData);
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }
    double charge = double.parse(paymentAmount.replaceCommasBdt());
    if (acOrCardBalance < charge) {
      showCustomSnackBar(context, S.of(context).invalid_balace);
    } else {
      AppHelper.showLoader(context, loader);

      SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
              purpose: await OTPPurposeTypeIdConstants.pensionSchemaOtpPurpose
                  .encrypted(),
              oTPType: await '1'.encrypted(),
              oTPId: await OTPPurposeTypeIdConstants.pensionSchemaOtpID
                  .toString()
                  .encrypted(),
              isOTPForCardMobile: false,
              isResent: false,
              appsReferenceCode: await AppHelper.appsReferenceCode(),
              oTPReferenceCode: "",
              preTxn: SendOTPPreTxn(
                  drAccountNo: await acOrCardNo.encrypted(),
                  drAccountType: await sourceType.encrypted(),
                  amount: paymentAmount.replaceCommasBdt(),
                  txnType: await 'PENSION'.encrypted())))
          .future);
      AppHelper.hideLoader(loader);

      if (response != null && response.globalResponse!.isValid!) {
        // AppHelper.of(context).showOTPBottomModal(this);
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Transfer From',
              value: sourceType.toUpperCase() == "CARD"
                  ? acOrCardNo.maskingCard()
                  : acOrCardNo),
          NameValuePairModel(
            name: 'Transfer To',
            value: billData.pid ?? '',
          ),
          NameValuePairModel(
              name: 'Transfer Amount',
              value: '${paymentAmount.toDoubleWithTwoDecimals()}'),
          NameValuePairModel(
              name: 'Remarks', value: 'Universal Pension Payment')
        ];
        userOtpRefCode = response.data!.oTPReferenceCode!;

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        if (context.mounted) {
          AppHelper.of(context)
              .showOTPInputDialog(this, transferData, userOtpRefCode);
        }
      } else {
        if (context.mounted) {
          showCustomSnackBar(context, S.of(context).failed_process);
        }
      }
    }
  }

  @override
  void onSourceDestinationAccCardSelect(
      SourceType sourceType,
      SourceOrDestination sourceOrDestination,
      String selectedAccCardNumber,
      String selectedAccCardAmount,
      String? cardClientID,
      int index) {
    this.sourceType = sourceType.name;
    acOrCardNo = selectedAccCardNumber;
    acOrCardBalance = selectedAccCardAmount.isNotEmpty
        ? double.parse(selectedAccCardAmount)
        : 0;
    updateTransferBtnEnableState();
  }

  void updateTransferBtnEnableState() {
    paymentAmount = ref.read(pensionSchemaFinalAmount).toString();
    if (acOrCardNo.isEmpty ||
        double.parse(paymentAmount.replaceCommasBdt()) <= 0) {
      return;
    } else {
      ref.read(pensionSchemePaymentBtnEnableState.notifier).state = true;
    }
  }

  @override
  void onCancelOTP() {
    Navigator.of(context).pop();
  }

  @override
  void onSubmitOTP(String value, String refCode) async {
    final billData = ref.read(pensionBillData);
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      double charge = double.parse(paymentAmount.replaceCommasBdt());

      // ignore: use_build_context_synchronously
      AppHelper.showLoader(context, loader);

      Map<String, dynamic> data = {};
      data["BillNo"] = await billData.pid.toString().encrypted();
      data["BillAmount"] = await paymentAmount.replaceCommasBdt().encrypted();
      data["TotalAmount"] = await paymentAmount.replaceCommasBdt().encrypted();
      data["DrAccountType"] = await sourceType.toUpperCase().encrypted();
      data["DrAccountNo"] = await acOrCardNo.encrypted();
      // for (int i = 0; i < ref.read(pensionData).details!.length; i++) {
      //   data["${ref.read(pensionData).details![i].fieldName}"] =
      //       "${ref.read(pensionData).details![i].value}";
      // }
      data["OTPServiceVerification"] = OTPServiceVerification(
              oTPGenerationReferenceCode: userOtpRefCode,
              purpose: OTPPurposeTypeIdConstants.pensionSchemaOtpPurpose,
              userOTPValue: await value.encrypted())
          .toJson();

      FeesPaymentRes? response = await ref.read(
          feesGetPaymentProvider(Tuple2(data, await 'PENSION'.encrypted()))
              .future);

      AppHelper.hideLoader(loader);
      paymentResult.source = sourceType.toUpperCase() == "CARD"
          ? acOrCardNo.maskingCard()
          : acOrCardNo;
      paymentResult.amount = paymentAmount;

      paymentResult.balance = acOrCardBalance > charge
          ? (acOrCardBalance - charge).toString()
          : "0.0";
      paymentResult.remarks = 'Pension Scheme Payment';
      paymentResult.date =
          DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());

      if (response != null &&
          response.globalResponse!.isValid! &&
          response.data!.isPaymentSuccess!) {
        paymentResult.success = true;
        // ignore: use_build_context_synchronously
        paymentResult.title = 'Pension Scheme Payment is Successful';
        paymentResult.subTitle =
            await response.globalResponse!.executionMessage!.decrypted();
        paymentResult.onSharePressed = () {};
        paymentResult.onInvoicePressed = () async {
          ReceiptDownloadRes? downloadResponse = await ref.read(
              feesDownloadInvoiceProvider(ReceiptDownloadData(
                      type: 'Bill',
                      transactionId: response.data!.transactionId))
                  .future);

          if (downloadResponse != null) {
            AppHelper.launchURL(downloadResponse.data!.sourceUrl!);
          } else {
            // ignore: use_build_context_synchronously
            showCustomSnackBar(context, S.of(context).failed_report_download);
          }
        };
      } else {
        paymentResult.success = false;
        paymentResult.title = 'Pension Scheme Payment Failed';
        paymentResult.subTitle = response != null
            ? await response.globalResponse!.executionMessage!.decrypted()
            : "";
      }
      paymentResult.onHomePressed = () async {
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/DashboardView',
          (Route<dynamic> route) => false,
        );
      };
      ref.read(feesPaymentResultState.notifier).state = paymentResult;

      if (context.mounted) {
        Navigator.of(context).pushNamed('/SchoolSuccessFailed');
      }
    } else {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet);
      }
    }
  }

  @override
  void resendOtp(ResendCallback callback) async {
    AppHelper.showLoader(context, loader);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: await OTPPurposeTypeIdConstants.pensionSchemaOtpPurpose
                .encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: await OTPPurposeTypeIdConstants.pensionSchemaOtpID
                .toString()
                .encrypted(),
            isOTPForCardMobile: false,
            isResent: true,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode,
            preTxn: SendOTPPreTxn(
                drAccountNo: await acOrCardNo.encrypted(),
                drAccountType: await sourceType.encrypted(),
                amount: await paymentAmount.replaceCommasBdt().encrypted(),
                txnType: await 'PENSION'.encrypted())))
        .future);
    if (response!.globalResponse!.isValid!) {
      callback.resendAction();
    } else {
      // ignore: use_build_context_synchronously
      showCustomSnackBar(context, S.of(context).failed_process);
    }
    AppHelper.hideLoader(loader);
  }
}
