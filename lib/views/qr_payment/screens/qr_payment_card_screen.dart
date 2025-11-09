import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_emi_status_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payload_parse_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/screens/qr_payment_emi_diolog_screen.dart';
import 'package:mtb_smart_banking/views/qr_payment/screens/qr_payment_otp_dialog_screen.dart';
import 'package:mtb_smart_banking/views/qr_payment/viewmodels/qr_payment_viewmodel.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

/*
 * Created on Wed Nov 27 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

// ignore: must_be_immutable
class QrPaymentCardScreent extends ConsumerStatefulWidget {
  QrPayloadParseResData qrPayLoadDOM;
  QrPaymentCardScreent({super.key, required this.qrPayLoadDOM});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _QrPaymentCardSelectionWidgetState();
}

class _QrPaymentCardSelectionWidgetState
    extends ConsumerState<QrPaymentCardScreent>
    implements
        QrPaymentEmiDiologScreenCallback,
        QrPaymentOtpDialogScreenCallback {
  final amountController = TextEditingController();
  final billerIdController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  //Card Selection Property
  String selectedCardType = '';
  String selectedCardNumber = '';
  String selectedCardClientId = '';
  String selectedCardPan = '';
  String cardAvailableBalance = '';

  //QR Payment EMI Status Variable
  bool isEmiPayment = false;
  String emiTenor = '';
  String emiInterestRate = '';
  String emiInstallmentAmount = '';

  //QR Merchant Otp Variable
  var merchantOtpRefCode = '';

  PaymentResult paymentResult = PaymentResult();

  QrEmiStatusResData? merchatEMIData;

  //list Item selection varibales
  final selectedIndexProvider = StateProvider<int>((ref) => -1);
  // final itemScalesProvider =
  //     StateProvider<List<double>>((ref) => List.filled(6, 1.0));

  var appRefCode = '';
  var otpRefCode = '';

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(selectedIndexProvider);
    // final itemScales = ref.watch(itemScalesProvider);
    //QR Payload Parsing Call
    // final qrPayloadProvider =
    //     ref.watch(qrPayloadDomProvider(widget.qrPayLoadDOM.qrPayload!));
    // Determine if the merchant's `ex2` contains "***" and get the hint text if needed
    String? billerHintText = 'Enter ID';
    if (widget.qrPayLoadDOM.ext2!.contains("***")) {
      for (var nameValuePairModel in widget.qrPayLoadDOM.ext2TagValue!) {
        if (nameValuePairModel.keyValue!.contains("***")) {
          billerHintText = "Enter ${nameValuePairModel.keyName!.split(":")[1]}";
          break;
        }
      }
    }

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
              extendedAppbar(context, 'QR Payment', true),
              Expanded(
                child: widget.qrPayLoadDOM.cards != null &&
                        widget.qrPayLoadDOM.cards!.isNotEmpty
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                            Padding(
                                padding: const EdgeInsets.all(16),
                                child: Form(
                                  key: _formKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8.0),
                                        decoration: CustomStyle.of(context)
                                            .getCBoxdecortion(),
                                        child: Text(
                                          '${widget.qrPayLoadDOM.merchantName}, ${widget.qrPayLoadDOM.merchantCity}',
                                          textAlign: TextAlign.center,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary),
                                        ),
                                      ),
                                      TextFormField(
                                        validator: (input) {
                                          if (input!.isEmpty) {
                                            return S
                                                .of(context)
                                                .fieldShouldNotBeEmpty;
                                          } else if (!input.contains(
                                              RegExp(r'^[\.\,\৳\s0-9]+$'))) {
                                            return S.of(context).invalidNumber;
                                          } else if (input.contains('..') ||
                                              input.contains(',,') ||
                                              input
                                                  .contains(RegExp(r'\s\s$'))) {
                                            return S.of(context).invalidNumber;
                                          } else {
                                            return null;
                                          }
                                        },
                                        keyboardType: TextInputType.number,
                                        textAlign: TextAlign.center,
                                        textAlignVertical:
                                            TextAlignVertical.center,
                                        controller: amountController,
                                        textInputAction: TextInputAction.done,
                                        style: textBody.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.primaryAltarColor ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary,
                                            fontWeight: FontWeight.w600),
                                        decoration: const InputDecoration(
                                          hintText:
                                              "Amount", // S.of(context).enter_amount,
                                        ),
                                      ),
                                      SizedBox(
                                          height:
                                              minHeight), // Equivalent to @dimen/eightDp

                                      Visibility(
                                        visible: widget.qrPayLoadDOM.ext2!
                                            .contains('***'),
                                        child: TextFormField(
                                          validator: (input) {
                                            if (input!.isEmpty) {
                                              return S
                                                  .of(context)
                                                  .fieldShouldNotBeEmpty;
                                            } else {
                                              return null;
                                            }
                                          },
                                          textAlign: TextAlign.center,
                                          textAlignVertical:
                                              TextAlignVertical.center,
                                          controller: billerIdController,
                                          textInputAction: TextInputAction.done,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.primaryAltarColor ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                              fontWeight: FontWeight.w600),
                                          decoration: InputDecoration(
                                            hintText:
                                                billerHintText, // S.of(context).enter_amount,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                )),
                            Text(
                              'OTP/PIN is not required for transactions below BDT 5,000',
                              textAlign: TextAlign.center,
                              style: textBody.copyWith(
                                  fontSize: 14,
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: widgetTitle(context, 'Select Card'),
                            ),
                            Expanded(
                                child: ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: widget.qrPayLoadDOM.cards!.length,
                              itemBuilder: (context, index) {
                                //Pick Item Card Data
                                final cardItem =
                                    widget.qrPayLoadDOM.cards![index];
                                return GestureDetector(
                                  onTap: () {
                                    ref
                                        .read(selectedIndexProvider.notifier)
                                        .state = index;
                                    selectedCardType = cardItem.cardType ?? '';
                                    selectedCardNumber =
                                        cardItem.maskedCard ?? '';
                                    selectedCardClientId =
                                        cardItem.customerCode ?? '';
                                    selectedCardPan = getSelectedMerchantPan(
                                        cardItem.productBin ?? '');
                                    cardAvailableBalance =
                                        cardItem.currentBalance ?? '0';
                                  },
                                  child: AnimatedScale(
                                    scale: selectedIndex == index ? 1 : .97,
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                    child: Container(
                                      margin: const EdgeInsets.only(
                                          left: 8.0, right: 8.0, bottom: 8.0),
                                      decoration: CustomStyle.of(context)
                                          .getCBoxdecortion()
                                          .copyWith(
                                              border: selectedIndex == index
                                                  ? Border.all(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.primaryAltarColor ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      width: 1)
                                                  : null),
                                      child: ListTile(
                                        leading: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            AppHelper.getOrgIcon(context,
                                                cardItem.cardVendor ?? ""),
                                            Text(cardItem.cardType ?? "",
                                                style: textSmall)
                                          ],
                                        ),
                                        title: Text(
                                          cardItem.maskedCard ?? '',
                                          style: textBody.copyWith(
                                              fontWeight: FontWeight.bold),
                                        ),
                                        subtitle: Text(
                                          cardItem.accountType ?? '',
                                          style: textSmall.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )),
                            CustomButton(
                              onPressed: selectedIndex != -1
                                  ? () {
                                      AppHelper.unfocus();
                                      if (_formKey.currentState != null &&
                                          _formKey.currentState!.validate()) {
                                        widget.qrPayLoadDOM.merchantAmount =
                                            amountController.text;
                                        bool isAmountHigh = double.parse(widget
                                                    .qrPayLoadDOM
                                                    .merchantAmount ??
                                                '0') >=
                                            5000;
                                        bool isCreditCard =
                                            selectedCardType.toLowerCase() ==
                                                "credit";

                                        if (widget.qrPayLoadDOM.isOnUs!) {
                                          if (isCreditCard && isAmountHigh) {
                                            // showQREmiOTPDialog(true, isAmountHigh);
                                            showQREmiEnableDialog();
                                          } else {
                                            showQREmiOTPDialog(
                                                false, isAmountHigh);
                                          }
                                        } else {
                                          showQREmiOTPDialog(
                                              false, isAmountHigh);
                                        }
                                      }
                                    }
                                  : null,
                              text: S.of(context).submit,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.primaryAltarColor ??
                                  Theme.of(context).colorScheme.primary,
                            ),
                          ])
                    : noDataFoundWidget(context, 'No Card Found'),
              ),
            ],
          )),
    );
  }

  //Depending ON Card Selection Merchant PAN will be updated
  String getSelectedMerchantPan(String issuerID) {
    String merchantPan;

    // Determine the merchant PAN based on issuer ID
    if (issuerID.startsWith("4")) {
      merchantPan = widget.qrPayLoadDOM.visaPAN ?? 'NA';
    } else if (issuerID.startsWith("5")) {
      merchantPan = widget.qrPayLoadDOM.masterCardPAN ?? 'NA';
    } else if (issuerID.startsWith("6")) {
      merchantPan = widget.qrPayLoadDOM.unionPayPAN ?? 'NA';
    } else {
      return widget.qrPayLoadDOM.banglaQrPAN ?? '';
    }

    // If allowedCards contains "BanglaQR" and merchantPan is "NA"
    // if (widget.qrPayLoadDOM.allowedCard!.contains("BanglaQR") &&
    //     merchantPan == "NA") {
    //   return widget.qrPayLoadDOM.banglaQrPAN ?? '';
    // }

    // Otherwise, return merchantPan
    return merchantPan;
  }

  //Dialog Animation
  // Custom Transition for Dialog
  // Route _createDialogRoute(Widget dialog) {
  //   return PageRouteBuilder(
  //     opaque: false, // Keeps the background semi-transparent
  //     pageBuilder: (context, animation, secondaryAnimation) => dialog,
  //     transitionsBuilder: (context, animation, secondaryAnimation, child) {
  //       const begin = Offset(0.0, 1.0); // Slide from bottom
  //       const end = Offset.zero; // To center
  //       const curve = Curves.easeInOut;

  //       var tween =
  //           Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
  //       var offsetAnimation = animation.drive(tween);

  //       return SlideTransition(
  //         position: offsetAnimation,
  //         child: child,
  //       );
  //     },
  //   );
  // }

  //Show EMI Enable Dialog
  showQREmiEnableDialog() {
    showDialog(
        context: context,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: QrPaymentEmiDiologScreen(
                callback: this,
                selectedCardNo: selectedCardNumber,
                qrAmountToPay: amountController.text,
                merchantId: widget.qrPayLoadDOM.merchantId ?? '',
              ),
            ));

    //           Navigator.of(context).push(_createDialogRoute(
    //   QrPaymentEmiDiologScreen(
    //               callback: this,
    //               selectedCardNo: '4998374983274823942',
    //               qrAmountToPay: amountController.text,
    //               merchantId: widget.qrPayLoadDOM.merchantId ?? '',
    //             ),
    // ));
  }

  //EMI OTP Dialog
  showQREmiOTPDialog(bool isEmi, bool isCardPinRequired) async {
    List<NameValuePairModel> transferData = [
      NameValuePairModel(
          name: 'Source Card', value: selectedCardNumber.maskingCard()),
      NameValuePairModel(
          name: 'Paying To', value: widget.qrPayLoadDOM.merchantName ?? ''),
      NameValuePairModel(
          name: 'Amount', value: 'BDT ${widget.qrPayLoadDOM.merchantAmount}'),
      NameValuePairModel(name: 'EMI', value: isEmi ? 'YES' : 'NO')
    ];
    showDialog(
        context: context,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: QrPaymentOtpDialogScreen(
                  callback: this,
                  transferData: transferData,
                  isMerchantOtpNeed: isEmi,
                  cardPinNeed: isCardPinRequired),
            ));
  }

  //This portion check where user Make Payment through EMI or not
  @override
  void onQRPaymentEmiSubmit(bool isEmi, String tenor, String interestRate,
      String installmentAmount, QrEmiStatusResData? qrEmiStatusResData) {
    isEmiPayment = isEmi;
    emiTenor = tenor;
    emiInterestRate = interestRate;
    emiInstallmentAmount = installmentAmount;
    merchatEMIData = qrEmiStatusResData;
    if (isEmi) {
      _merchantOtpSentApiCalling(false);
    } else {
      bool isHighPayment =
          double.parse(widget.qrPayLoadDOM.merchantAmount ?? '0') >= 5000;
      showQREmiOTPDialog(isEmi, isHighPayment);
    }
  }

  //final QR Payment Begin Here
  @override
  void onQRPaymentEmiOTPSubmit(String merchantOTP, String cardPIN) async {
    /* QR Payment Begin Here, First Generate Requested Data Object depending on EMI or not, Card PIN required or not Or Norlam Payment 
    If Amount Greater Than Or Equal to 5000 then Card PIN required & If Customer Payment with EMI then Merchant OTP required  & 
    User can make emi payment only if the QR is OnUs and Amount is more than 5000 */

    //OTP Object Optional
    OTPServiceVerification? otpServiceVerification;
    if (merchantOTP.isNotEmpty) {
      otpServiceVerification = OTPServiceVerification(
          oTPGenerationReferenceCode: merchantOtpRefCode,
          userOTPValue: merchantOTP,
          purpose: OTPPurposeTypeIdConstants.qrPaymentPurpose);
    }

    //Assign EMI Varibale And Card PIN And Selected Card Varibale to Payment Data Object
    widget.qrPayLoadDOM.cardPIN = cardPIN;
    widget.qrPayLoadDOM.isEmi = isEmiPayment;
    widget.qrPayLoadDOM.emiInterestRate = emiInterestRate;
    widget.qrPayLoadDOM.emiInstallmentAmount = emiInstallmentAmount;
    widget.qrPayLoadDOM.selectedMerchantPan = selectedCardPan;
    widget.qrPayLoadDOM.maskedCardNo = selectedCardNumber;
    widget.qrPayLoadDOM.selectedCardClientId = selectedCardClientId;
    widget.qrPayLoadDOM.selectedCardType = selectedCardType;

    //API Call Starting
    OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    final response = await ref.read(qrPaymentResponseProvider(
            Tuple2(widget.qrPayLoadDOM, otpServiceVerification))
        .future);
    AppHelper.hideLoader(loader);

    //Api Calling Done, Now Check Response
    paymentResult.source = widget.qrPayLoadDOM.maskedCardNo;
    paymentResult.destination = widget.qrPayLoadDOM.merchantName;

    paymentResult.amount =
        '${double.parse(widget.qrPayLoadDOM.merchantAmount ?? '0')}';

    paymentResult.date =
        DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());
    if (response.globalResponse!.isValid!) {
      paymentResult.success = true;
      paymentResult.title = 'QR Payment Successful';

      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? '');
      paymentResult.onSharePressed = () {};
      paymentResult.onInvoicePressed = () async {
        ReceiptDownloadRes? downloadRes = await ref.read(
            feesDownloadInvoiceProvider(ReceiptDownloadData(
                    type: 'QR', transactionId: response.data!.trxnId ?? '0'))
                .future);

        if (downloadRes != null) {
          AppHelper.launchURL(downloadRes.data!.sourceUrl!);
        } else {
// ignore: use_build_context_synchronously
          showCustomSnackBar(context, S.of(context).failed_report_download);
        }
        //showCustomSnackBar(context, S.of(context).not_available);
      };
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else if (!response.globalResponse!.isValid!) {
      paymentResult.success = false;
      paymentResult.title = 'QR Payment Failed';
      paymentResult.subTitle = await AppHelper.getDecrypted(
          response.globalResponse?.executionMessage ?? "");
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    } else {
      paymentResult.success = false;
      paymentResult.title = 'QR Payment Failed';
      paymentResult.subTitle = "";
      // paymentResult.remarks = remarks;
      ref.read(feesPaymentResultState.notifier).state = paymentResult;
    }
    paymentResult.onHomePressed = () async {
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/DashboardView',
        (Route<dynamic> route) => false,
      );
    };
    if (context.mounted) {
      Navigator.of(context).pushNamed('/SchoolSuccessFailed');
    }
  }

  //Merchant OTP Sent APi Calling
  void _merchantOtpSentApiCalling(bool isResent) async {
    //API Call Starting
    OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    try {
      final response = await ref.read(qrMerchantOTPProvider(Tuple5(
              merchatEMIData!,
              isResent,
              Tuple3(emiTenor, emiInstallmentAmount,
                  widget.qrPayLoadDOM.merchantAmount!),
              appRefCode,
              otpRefCode))
          .future);
      AppHelper.hideLoader(loader);
      if (response.globalResponse!.isValid! && response.data != null) {
        otpRefCode = response.data!.oTPReferenceCode ?? '';
        bool isHighPayment =
            double.parse(widget.qrPayLoadDOM.merchantAmount ?? '0') >= 5000;
        showQREmiOTPDialog(true, isHighPayment);
      } else {
        if (context.mounted) {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      }
    } on Exception catch (_) {
      AppHelper.hideLoader(loader);
    }
  }

  //Merchant OTP Resend call here
  @override
  void resendOtp() {
    _merchantOtpSentApiCalling(true);
  }
}
