import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/fees_payment_model.dart';
import 'package:mtb_smart_banking/views/school_fees/model/institute_detail_req.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/views/school_fees/model/receipt_download.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_institute.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/OwnAccountCardTransfer.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

final feesPaymentResultState =
    StateProvider<PaymentResult>((ref) => PaymentResult());

final toolbarTitleState = StateProvider<String>((ref) => '');
final transactionsTypeState = StateProvider<String>((ref) => '');

// ignore: must_be_immutable
class SchoolFeesPayment extends ConsumerStatefulWidget {
  Tuple2<String, String> service;
  SchoolFeesPayment({super.key, required this.service});

  @override
  ConsumerState<SchoolFeesPayment> createState() => _SchoolFeesPaymentState();
}

class _SchoolFeesPaymentState extends ConsumerState<SchoolFeesPayment>
    implements
        OTPInputWidgetCallback,
        AmountCallbacks,
        SourceDestinationCallbacks {
  final invoiceIdController = TextEditingController();
  final remarksController = TextEditingController();
  PaymentResult paymentResult = PaymentResult();

  String sourceType = "";
  String acOrCardNo = "";
  double acOrCardBalance = 0;

  late OverlayEntry loader;
  String amount = "0";
  String remarks = "";
  double serviceCharge = 0;
  double vat = 0;
  String userOtpRefCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      backgroundColor:
          Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
              Colors.white,
      body: Column(
        children: [
          extendedAppbar(context, widget.service.item2, false),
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
                            transactionType: ref.read(transactionsTypeState),
                          ),
                          Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                children: [
                                  if (ref.read(instituteInfoState).instituteName !=
                                          null &&
                                      ref
                                          .read(instituteInfoState)
                                          .instituteName!
                                          .isNotEmpty)
                                    Wrap(
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                                flex: 1,
                                                child: Text(S.of(context).paying_to)),
                                            Expanded(
                                              flex: 2,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      ref
                                                              .read(
                                                                  instituteInfoState)
                                                              .instituteName ??
                                                          '',
                                                      style: textBodyBold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)

                                                    ),
                                                  ),
                                                  AppHelper.of(context)
                                                      .getNetworkImageWithSize(ref
                                                              .read(
                                                                  instituteInfoState)
                                                              .image ??
                                                          ''),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        if (ref.read(feesGetBillDataState).details !=
                                                null &&
                                            ref
                                                .read(feesGetBillDataState)
                                                .details!
                                                .isNotEmpty)
                                          const Padding(
                                            padding:
                                                EdgeInsets.symmetric(vertical: 8),
                                            child: Divider(
                                              color: Colors.grey,
                                            ),
                                          ),
                                      ],
                                    ),
                                  if (double.parse(ref
                                              .read(feesGetBillDataState)
                                              .totalAmount ??
                                          "0") >
                                      0)
                                    Wrap(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(S.of(context).total_amount),
                                            Text(
                                              AppHelper.getCurrencyFormatedText(
                                                  double.parse(ref
                                                          .read(feesGetBillDataState)
                                                          .totalAmount ??
                                                      "0"),
                                                  S.of(context).currency_bdt),
                                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                            )
                                          ],
                                        ),
                                        if (ref.read(feesGetBillDataState).details !=
                                                null &&
                                            ref
                                                .read(feesGetBillDataState)
                                                .details!
                                                .isNotEmpty)
                                          const Padding(
                                            padding:
                                                EdgeInsets.symmetric(vertical: 8),
                                            child: Divider(
                                              color: Colors.grey,
                                            ),
                                          ),
                                      ],
                                    ),
                                  processData(),
                                ],
                              )),
                          if ((ref.read(feesGetBillDataState).isPartialAmount !=
                                      null &&
                                  ref.read(feesGetBillDataState).isPartialAmount!) ||
                              (ref.read(feesGetBillDataState).isRemarksRequired !=
                                      null &&
                                  ref.read(feesGetBillDataState).isRemarksRequired!))
                            AmountPickerWidget(
                              amountCallbacks: this,
                              showAmount:
                                  ref.read(feesGetBillDataState).isPartialAmount!,
                              showRemarks:
                                  ref.read(feesGetBillDataState).isRemarksRequired!,
                            )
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
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                    Expanded(
                      child: CustomButton(
                        onPressed: acOrCardNo.isNotEmpty && acOrCardBalance > 0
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
    );
  }

  Wrap showBalance(BuildContext context, double balance) {
    return Wrap(
      direction: Axis.vertical,
      children: [
        SizedBox(
          height: minHeight,
        ),
        Text(
          S.of(context).available_balance,
          style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
        ),
        SizedBox(
          height: minHeight / 2,
        ),
        Text(
          AppHelper.getCurrencyFormatedText(
              balance, S.of(context).currency_bdt),
          style: textMedium.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget processData() {
    return Column(
      children:
          List.generate(ref.read(feesGetBillDataState).details!.length, (i) {
        return Wrap(
          children: [
            Row(
              children: [
                Expanded(
                    child: Text(
                        ref.read(feesGetBillDataState).details![i].label!)),
                Expanded(
                  child: Text(
                    textAlign: TextAlign.end,
                    ref.read(feesGetBillDataState).details![i].value ?? "",
                    style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                  ),
                )
              ],
            ),
            if (i != ref.read(feesGetBillDataState).details!.length - 1)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Divider(
                  color: Colors.grey,
                ),
              )
          ],
        );
      }),
    );
  }

  Future<void> submitForm() async {
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (ref.read(feesGetBillDataState).isPartialAmount! &&
        double.parse(amount.replaceCommasBdt()) == 0) {
      showCustomSnackBar(context, S.of(context).enter_amount, isError: true);
      return;
    }
    double charge = double.parse(
        (!ref.read(feesGetBillDataState).isPartialAmount!
            ? ref.read(feesGetBillDataState).totalAmount!.replaceCommasBdt()
            : amount.replaceCommasBdt()));
    if (acOrCardBalance < charge) {
      showCustomSnackBar(context, S.of(context).invalid_balace);
    } else {
      AppHelper.showLoader(context, loader);

      OTPGenParams otpData = ref.read(otpGenParamState);
      SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
              purpose: otpData.purpose,
              oTPType: await AppHelper.getEncypted("1"),
              oTPId: otpData.oTPId,
              isOTPForCardMobile: false,
              isResent: false,
              appsReferenceCode: await AppHelper.appsReferenceCode(),
              oTPReferenceCode: "",
              preTxn: SendOTPPreTxn(
                  drAccountNo: await acOrCardNo.encrypted(),
                  drAccountType: await sourceType.encrypted(),
                  amount: !ref.read(feesGetBillDataState).isPartialAmount!
                      ? ref
                          .read(feesGetBillDataState)
                          .totalAmount!
                          .replaceCommasBdt()
                      : amount.replaceCommasBdt(),
                  txnType: ref.read(instituteInfoState).serviceType)))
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
              value: ref.read(instituteInfoState).instituteName!),
          NameValuePairModel(
              name: 'Total Amount',
              value:
                  '${S.of(context).currency_bdt.toUpperCase()} ${(charge + serviceCharge + vat).formatWithCommasAndTwoDecimals()}'),
          NameValuePairModel(name: 'Remarks', value: remarks)
        ];
        userOtpRefCode = response.data!.oTPReferenceCode!;

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      } else {
        if (response != null && response.globalResponse != null) {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        } else {
          showCustomSnackBar(context, S.of(context).failed_process);
        }
      }
    }
  }

  @override
  void onAmountListen(String value) {
    amount = value;
  }

  @override
  void onRemarksListen(String value) {
    remarks = value;
  }

  @override
  void onCancelOTP() {
    //Navigator.of(context).pop();
  }

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      double charge = double.parse(
          (!ref.read(feesGetBillDataState).isPartialAmount!
              ? ref.read(feesGetBillDataState).totalAmount!.replaceCommasBdt()
              : amount.replaceCommasBdt()));

      // ignore: use_build_context_synchronously
      AppHelper.showLoader(context, loader);
      OTPGenParams otpData = ref.read(otpGenParamState);

      Map<String, dynamic> data = {};
      data["InstituteId"] = ref.read(instituteIdEncState);
      data["TotalAmount"] = "${ref.read(feesGetBillDataState).totalAmount}";
      data["DrAccountType"] = sourceType;
      data["DrAccountNo"] = acOrCardNo;
      for (int i = 0; i < ref.read(feesGetBillDataState).details!.length; i++) {
        data["${ref.read(feesGetBillDataState).details![i].fieldName}"] =
            "${ref.read(feesGetBillDataState).details![i].value}";
      }
      data["OTPServiceVerification"] = OTPServiceVerification(
              oTPGenerationReferenceCode: userOtpRefCode,
              purpose: otpData.purpose,
              userOTPValue: await AppHelper.getEncypted(value))
          .toJson();
      if (ref.read(feesGetBillDataState).isPartialAmount!) {
        data["TotalAmount"] = amount.replaceCommasBdt();
      }
      if (ref.read(feesGetBillDataState).isRemarksRequired!) {
        data["Remarks"] = remarks;
      }

      paymentResult.source = sourceType.toUpperCase() == "CARD"
          ? acOrCardNo.maskingCard()
          : acOrCardNo;
      paymentResult.amount = '${charge + serviceCharge + vat}';

      paymentResult.balance = acOrCardBalance > charge
          ? (acOrCardBalance - charge).toString()
          : "0.0";
      paymentResult.remarks = remarks;
      paymentResult.date =
          DateFormat('dd MMM, yyyy kk:mm', "en_US").format(DateTime.now());

      FeesPaymentRes? response = await ref.read(feesGetPaymentProvider(
              Tuple2(data, ref.read(instituteInfoState).serviceType!))
          .future);

      AppHelper.hideLoader(loader);
      if (response != null &&
          response.globalResponse!.isValid! &&
          response.data!.isPaymentSuccess!) {
        paymentResult.success = true;
        // ignore: use_build_context_synchronously
        paymentResult.title = widget.service.item2;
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
        paymentResult.title = widget.service.item2;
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
  void onChargeVatListen(String vat, String charge) {
    serviceCharge = double.parse(charge);
    this.vat = double.parse(vat);
  }

  @override
  Future<void> resendOtp(ResendCallback callback) async {
    AppHelper.showLoader(context, loader);

    OTPGenParams otpData = ref.read(otpGenParamState);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: otpData.purpose,
            oTPType: await AppHelper.getEncypted("1"),
            oTPId: otpData.oTPId,
            isOTPForCardMobile: false,
            isResent: true,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
            preTxn: SendOTPPreTxn(
                drAccountNo: await acOrCardNo.encrypted(),
                drAccountType: await sourceType.encrypted(),
                amount: !ref.read(feesGetBillDataState).isPartialAmount!
                    ? ref.read(feesGetBillDataState).totalAmount!
                    : amount,
                txnType: ref.read(instituteInfoState).serviceType)))
        .future);
    if (response!.globalResponse!.isValid!) {
      callback.resendAction();
    } else {
      // ignore: use_build_context_synchronously
      showCustomSnackBar(context, S.of(context).failed_process);
    }
    AppHelper.hideLoader(loader);
  }

  @override
  void onSourceDestinationAccCardSelect(
      SourceType sourceType,
      SourceOrDestination sourceOrDestination,
      String selectedAccCardNumber,
      String selectedAccCardAmount,
      String? cardClientID,
      int index) {
    serviceCharge = 0;
    vat = 0;
    remarks = "";

    setState(() {
      this.sourceType = sourceType.name;
      acOrCardNo = selectedAccCardNumber;
      acOrCardBalance = selectedAccCardAmount.isNotEmpty
          ? double.parse(selectedAccCardAmount)
          : 0;
    });
  }
}
