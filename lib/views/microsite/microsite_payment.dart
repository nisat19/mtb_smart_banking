// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: use_build_context_synchronously
import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/enums/AppEnums.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/microsite/view_models/microsite_viewmodel.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:tuple/tuple.dart';

class MicrositePayment extends ConsumerStatefulWidget {
  Tuple2<MicrositeRedirectResp, String> service;
  MicrositePayment({super.key, required this.service});

  @override
  ConsumerState<MicrositePayment> createState() => _MicrositePaymentState();
}

class _MicrositePaymentState extends ConsumerState<MicrositePayment>
    implements SourceDestinationCallbacks, OTPInputWidgetCallback {
  late OverlayEntry loader;
  String sourceType = "";
  String acOrCardNo = "";
  double acOrCardBalance = 0;
  var userOtpRefCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
              extendedAppbar(context, S.of(context).payment, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SourceDestinationAccountCardSelectionWidget(
                                sourceOrDestination: SourceOrDestination.source,
                                sourceDestinationCallbacks: this,
                                transactionType: "MICROSITE",
                              ),
                              Card(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.backgroundColor ??
                                    Colors.white,
                                elevation: 0,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "Payment Details",
                                        style: textSmall.copyWith(
                                            color: Theme.of(context)
                                                    .extension<CustomThemes>()
                                                    ?.textPrimary ??
                                                Theme.of(context)
                                                    .colorScheme
                                                    .primary),
                                      ),
                                      SizedBox(
                                        height: minHeight / 2,
                                      ),
                                      Container(
                                        padding: const EdgeInsets.all(8.0),
                                        decoration: CustomStyle.of(context)
                                            .getCBoxdecortion(),
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Text("Total",
                                                    style: textBody.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary)),
                                                const Spacer(),
                                                Text(
                                                  "৳ ${widget.service.item1.data!.totalAmount ?? "0"}",
                                                  style: textSemiLarge.copyWith(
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
                                            SizedBox(
                                              height: minHeight,
                                            ),
                                            billView(
                                              [
                                                NameValuePair(
                                                    name: "Merchant Name",
                                                    value: widget.service.item1
                                                        .data!.merchantName)
                                              ],
                                            ),
                                            SizedBox(
                                              height: minHeight,
                                            ),
                                            billView([
                                              NameValuePair(
                                                  name: "Bill No",
                                                  value: widget.service.item1
                                                      .data!.billNo)
                                            ]),
                                            SizedBox(
                                              height: minHeight,
                                            ),
                                            billView(
                                              [
                                                NameValuePair(
                                                    name: "Bill Amount",
                                                    value: widget.service.item1
                                                        .data!.totalBillAmount),
                                                NameValuePair(
                                                  name: "Charge",
                                                  value: widget.service.item1
                                                      .data!.chargeAmt,
                                                ),
                                                NameValuePair(
                                                    name: "Vat",
                                                    value: widget.service.item1
                                                        .data!.vatAmt)
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
                              // cancelMicrositePayment();
                              log("${sourceType.toUpperCase()} : {$acOrCardNo} : $acOrCardBalance");
                            },
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            onPressed: (sourceType.toUpperCase() == 'CARD' &&
                                        acOrCardNo.isNotEmpty) ||
                                    (sourceType.toUpperCase() != 'CARD' &&
                                        acOrCardNo.isNotEmpty &&
                                        acOrCardBalance > 0)
                                ? () {
                                    submitForm(false);
                                  }
                                : null,
                            text: S.of(context).submit,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Widget billView(List<NameValuePair> data) {
    List<Widget> items = [];
    for (int i = 0; i < data.length; i++) {
      items.add(Expanded(
        child: Column(
          crossAxisAlignment: i == 0
              ? CrossAxisAlignment.start
              : i == 1
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.end,
          children: [
            Text(
              data[i].name ?? "",
              style: textSmall.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            ),
            Text(
              data[i].value ?? "",
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            ),
          ],
        ),
      ));
    }
    return Row(
      children: items,
    );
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
    setState(() {});
  }

  Future<void> submitForm(bool isResent) async {
    double totalPayable =
        double.parse(widget.service.item1.data!.totalAmount ?? "0");
    if (acOrCardBalance < totalPayable) {
      showCustomSnackBar(context, S.of(context).invalid_balace);
    } else {
      AppHelper.showLoader(context, loader);

      SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
              purpose: await widget.service.item2.encrypted(),
              oTPType: await AppHelper.getEncypted("1"),
              oTPId: await OTPPurposeTypeIdConstants.shohozServiceOtpID
                  .toString()
                  .encrypted(),
              isOTPForCardMobile: false,
              isResent: isResent,
              appsReferenceCode: await AppHelper.appsReferenceCode(),
              oTPReferenceCode: userOtpRefCode.isNotEmpty
                  ? userOtpRefCode
                  : await ''.encrypted(),
              preTxn: null))
          .future);
      AppHelper.hideLoader(loader);

      if (!isResent && response != null && response.globalResponse!.isValid!) {
        userOtpRefCode = response.data?.oTPReferenceCode ?? '';
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Transfer From',
              value: sourceType.toUpperCase() == "CARD"
                  ? acOrCardNo.maskingCard()
                  : acOrCardNo),
          if (widget.service.item1.data != null)
            NameValuePairModel(
                name: 'Transfer To',
                value: widget.service.item1.data!.merchantName ?? ""),
          NameValuePairModel(
              name: 'Total Amount',
              value: totalPayable.formatWithCommasAndTwoDecimals()),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context).showOTPInputDialog(
            this, transferData, response.data!.oTPReferenceCode!);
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
  void onCancelOTP() {}

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    AppHelper.showLoader(context, loader);
    final response = await ref.read(micrositePaymentProvider(
            MicroPaymentReqData(
                billNo: await widget.service.item1.data!.billNo!.encrypted(),
                clientId: await widget.service.item2.encrypted(),
                drAccountNo: await acOrCardNo.encrypted(),
                drAccountType: await sourceType.encrypted(),
                oTPServiceVerification: OTPServiceVerification(
                    oTPGenerationReferenceCode: refCode,
                    purpose: await widget.service.item2.encrypted(),
                    userOTPValue: await value.encrypted()),
                totalAmount:
                    await (widget.service.item1.data!.totalAmount ?? "")
                        .encrypted()))
        .future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null && response.data != null) {
      Navigator.of(context).popAndPushNamed("/MicrositeContent",
          arguments: Tuple3(
              MicroContentRespData(url: response.data!.formTemplate!),
              widget.service.item2,
              widget.service.item2));
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(true);
  }

  Future<void> cancelMicrositePayment() async {
    AppHelper.showLoader(context, loader);
    final response = await ref.read(micrositeCancelProvider(
            Tuple2(widget.service.item2, widget.service.item1.data!.billNo!))
        .future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null &&
        response.globalResponse!.isValid! &&
        response.data != null) {
      Navigator.of(context).popAndPushNamed("/MicrositeContent",
          arguments: Tuple3(
              MicroContentRespData(url: response.data!.formTemplate!),
              widget.service.item2,
              widget.service.item2));
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }
}

class NameValuePair {
  String? name;
  String? value;
  NameValuePair({this.name, this.value});
}
