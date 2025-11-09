/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/constants/otp_purpose_typeId_constants.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/common_widget/choose_card_widget.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/model/card_summary_by_status_req_response.dart';
import 'package:mtb_smart_banking/views/card_pin_service/models/card_pin_reset_change_req.dart';
import 'package:mtb_smart_banking/views/card_pin_service/viewmodels/card_pin_service_viewmodel.dart';
import 'package:mtb_smart_banking/views/card_pin_service/widgets/choose_card_by_status.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/password/widgets/PasswordChangeTextFieldWidget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';

class CardPinChangeResetScreen extends ConsumerStatefulWidget {
  const CardPinChangeResetScreen({super.key});

  @override
  ConsumerState<CardPinChangeResetScreen> createState() =>
      _CardPinChangeResetScreenState();
}

class _CardPinChangeResetScreenState
    extends ConsumerState<CardPinChangeResetScreen>
    implements CardSelectionCallbacks, OTPInputWidgetCallback {
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final cardExpiryController = TextEditingController();
  late CardSummaryData selectedCardSummaryData;
  String selectedCardNumber = '';
  final _formKey = GlobalKey<FormState>();
  var userOtpRefCode = '';

  final serviceTypeSelectionPosi = StateProvider((ref) => 0);

  String appSignature = '';

  @override
  void initState() {
    super.initState();

    if (Platform.isAndroid) {
      getSignature();
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  Widget build(BuildContext context) {
    final serviceTypePosi = ref.watch(serviceTypeSelectionPosi);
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
              extendedAppbar(context, S.of(context).card_pin_service, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Form(
                          key: _formKey,
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  ChooseCardByStatusWidget(
                                      cardSelectionCallbacks: this),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  widgetTitle(context,'Service Type'),
                                  Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Radio<int>(
                                                value: 0,
                                                groupValue: serviceTypePosi,
                                                onChanged: (int? value) {
                                                  ref
                                                      .read(
                                                          serviceTypeSelectionPosi
                                                              .notifier)
                                                      .state = value!;
                                                },
                                              ),
                                               Text(
                                                'PIN Generation',
                                                style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Radio<int>(
                                                value: 1,
                                                groupValue: serviceTypePosi,
                                                onChanged: (int? value) {
                                                  ref
                                                      .read(
                                                          serviceTypeSelectionPosi
                                                              .notifier)
                                                      .state = value!;
                                                },
                                              ),
                                               Text('PIN Change',
                                                  style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  widgetTitle(context,'Card Expiry Date'),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0),
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    child: FormFieldStyle(
                                      controller: cardExpiryController,
                                      textInputType: TextInputType.number,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(
                                            4), // Limit input to 5 characters (MM/YY)
                                        CardExpiryDateFormatter(),
                                      ],
                                      label: 'MM/YY',
                                      hint: 'Expiry Date',
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                                  widgetTitle(context,'Card PIN Setup'),
                                  Container(
                                    decoration: CustomStyle.of(context)
                                        .getCBoxdecortion(),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        children: [
                                          Visibility(
                                            visible: serviceTypePosi == 1,
                                            child: Column(
                                              children: [
                                                PasswordChangeTextFieldWidget(
                                                  controller:
                                                      oldPasswordController,
                                                  hint: 'Enter 4 digit Old PIN',
                                                  label: 'Old PIN',
                                                  validationMsg:
                                                      '4 Digit PIN required',
                                                  keyboardType:
                                                      TextInputType.phone,
                                                  secureText: true,
                                                  fieldType: FieldType.password,
                                                  validator: (input) {
                                                    if (input!.isEmpty ||
                                                        input.length < 4) {
                                                      return '4 Digit PIN required';
                                                    } else {
                                                      return null;
                                                    }
                                                  },
                                                ),
                                                SizedBox(
                                                  height: minHeight,
                                                ),
                                              ],
                                            ),
                                          ),
                                          PasswordChangeTextFieldWidget(
                                            label: 'Enter New PIN',
                                            hint: 'New PIN',
                                            controller: newPasswordController,
                                            validationMsg:
                                                '4 Digit PIN required',
                                            keyboardType: TextInputType.phone,
                                            secureText: true,
                                            fieldType: FieldType.password,
                                            validator: (input) {
                                              if (input!.isEmpty ||
                                                  input.length < 4) {
                                                return '4 Digit PIN required';
                                              } else {
                                                return null;
                                              }
                                            },
                                          ),
                                          SizedBox(
                                            height: minHeight,
                                          ),
                                          PasswordChangeTextFieldWidget(
                                            label: 'Confirm New PIN',
                                            hint: 'Confirm New PIN',
                                            controller:
                                                confirmPasswordController,
                                            validationMsg:
                                                '4 Digit PIN required',
                                            keyboardType: TextInputType.phone,
                                            secureText: true,
                                            fieldType: FieldType.password,
                                            validator: (input) {
                                              if (input!.isEmpty ||
                                                  input.length < 4) {
                                                return '4 Digit PIN required';
                                              } else {
                                                return null;
                                              }
                                            },
                                          ),
                                          SizedBox(
                                            height: minHeight,
                                          ),
                                          Text(
                                            serviceTypePosi == 0
                                                ? S
                                                    .of(context)
                                                    .pin_generation_rule
                                                : S.of(context).pin_change_rule,
                                            style:
                                                textBody.copyWith(fontSize: 12),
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
                      ),
                    ),
                    CustomButton(
                      onPressed: () {
                        AppHelper.unfocus();
                        if (_formKey.currentState != null &&
                            _formKey.currentState!.validate()) {
                          if (confirmPasswordController.text !=
                              newPasswordController.text) {
                            showCustomSnackBar(context,
                                'New password & confirm password must be same',
                                isError: true);
                          } else {
                            generateOtp(context);
                          }
                        }
                      },
                      text: S.of(context).submit,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Future<void> generateOtp(context) async {
    AppHelper.unfocus();
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);

    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
        purpose:
            await OTPPurposeTypeIdConstants.pinServiceOtpPurpose.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await OTPPurposeTypeIdConstants.pinServiceOtpID
            .toString()
            .encrypted(),
        isOTPForCardMobile: true,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await selectedCardNumber.encrypted(),
            drAccountType: await 'CARD'.encrypted(),
            crAccountNo: '',
            amount: '',
            txnType: ''));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name:
                  'Card PIN ${ref.read(serviceTypeSelectionPosi) == 0 ? "Generation" : 'Change'} For ',
              value: selectedCardSummaryData.maskedCard ?? ''),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
    }
  }

  @override
  void onCardTypeSelection(CardSummaryData data) async {
    selectedCardSummaryData = data;
    selectedCardNumber = await data.accountNumber!.decrypted();
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader;
    if (context.mounted) {
      loader = AppHelper.overlayLoader(context);
      AppHelper.showLoader(context, loader);
    }

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await value.encrypted(),
        purpose:
            await OTPPurposeTypeIdConstants.pinServiceOtpPurpose.encrypted());

    CardPinResetChangeReqData reqData = CardPinResetChangeReqData(
        cardNumber: await selectedCardNumber.encrypted(),
        cardExpiryDate: await cardExpiryController.text.encrypted(),
        oldCardPin: await oldPasswordController.text.encrypted(),
        newCardPin: await newPasswordController.text.encrypted(),
        reason:
            await (ref.read(serviceTypeSelectionPosi) == 0 ? 'RESET' : 'CHANGE')
                .encrypted(),
        oTPServiceVerification: otpData);

    final resetChangeResponse =
        await ref.read(cardsPinServiceProvider(reqData).future);

    if (resetChangeResponse!.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title:
              'Card PIN ${ref.read(serviceTypeSelectionPosi) == 0 ? 'Change' : 'Reset'} is Successful',
          message:
              'For your security, please do not share your card PIN with anyone.\nMTB will not ask for the card PIN',
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      if (context.mounted) {
        AppHelper.handleExecutionFailed(
            context, resetChangeResponse.globalResponse);
      }
    }

    AppHelper.hideLoader(loader);
  }

  @override
  void resendOtp(ResendCallback callback) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet);
      }
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    if (context.mounted) AppHelper.showLoader(context, loader);

    ref.read(otpDataStateProvider).isResent = true;
    ref.read(otpDataStateProvider).oTPReferenceCode = userOtpRefCode;

    SendOTPRes? response = await ref
        .read(transferOTPProvider(ref.read(otpDataStateProvider)).future);
    AppHelper.hideLoader(loader);

    if (context.mounted) {
      showCustomSnackBar(
          context,
          (await response?.globalResponse?.executionMessage
                  .toString()
                  .decrypted()) ??
              "");
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }
}
