/*
 * Created on Tue Oct 08 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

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
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/widgets/card_selection_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/models/card_limit_dom.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/models/card_limit_update_dom.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/viewmodels/card_limit_update_viewmodel.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

class CardLimitUpdateScreen extends ConsumerStatefulWidget {
  const CardLimitUpdateScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CardLimitUpdateScreenState();
}

class _CardLimitUpdateScreenState extends ConsumerState<CardLimitUpdateScreen>
    with WidgetsBindingObserver
    implements CardSelectionCallback, OTPInputWidgetCallback {
  final selectedCardNoProvider = StateProvider<String>((ref) => '');
  TextEditingController intTrnxCount = TextEditingController();
  TextEditingController intTrnxAmount = TextEditingController();
  TextEditingController posTrnxCount = TextEditingController();
  TextEditingController posTrnxAmount = TextEditingController();

  CardLimitDetails internationalLimit = CardLimitDetails();
  CardLimitDetails posLimit = CardLimitDetails();
  Contactless contactlessLimit = Contactless();

  final intTxnEnableProvider = StateProvider<bool>((ref) => false);
  final ecommerceTxnEnableProvider = StateProvider<bool>((ref) => false);
  final contactLessEnableProvider = StateProvider<bool>((ref) => false);
  final isSwitchDataSavedProvider = StateProvider<bool>((ref) => false);

  late OverlayEntry loader;
  String appSignature = '';
  String userOtpRefCode = "";

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    if (Platform.isAndroid) {
      getSignature();
    }
    super.initState();
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  @override
  void dispose() {
    // Remove the observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedCardNo = ref.watch(selectedCardNoProvider);
    final dataListAsync = ref.watch(cardLimitProfileProvider(selectedCardNo));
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
            extendedAppbar(context, 'Card Limit Setting', false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                      child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          CardSelectionWidget(
                            cardSelectionCallback: this,
                            sourceOrDestination:
                                SourceOrDestination.destination,
                            isLoadCardDetails: false,
                            cardFor: 'card_credit_prepaid',
                          ),
                          dataListAsync.when(
                              loading: () => builderLoader(
                                  MediaQuery.of(context).size.height / 2,
                                  MediaQuery.of(context).size.width),
                              error: (error, stackTrace) {
                                return noDataFoundWidget(context, selectedCardNo.isEmpty
                                    ? ''
                                    : 'No Data Found');
                              },
                              data: (limitData) {
                                if (limitData.globalResponse!.isValid! &&
                                    limitData.data != null) {
                                  internationalLimit =
                                      limitData.data!.international!;

                                  posLimit = limitData.data!.pos!;
                                  contactlessLimit =
                                      limitData.data!.contactless!;

                                  SchedulerBinding.instance
                                      .addPostFrameCallback((_) {
                                    if (!ref.read(isSwitchDataSavedProvider)) {
                                      ref
                                          .read(intTxnEnableProvider.notifier)
                                          .state = internationalLimit
                                              .transactionStatus ==
                                          'ON';
                                      ref
                                              .read(ecommerceTxnEnableProvider
                                                  .notifier)
                                              .state =
                                          internationalLimit.ecommerceStatus ==
                                              'ON';
                                      ref
                                              .read(contactLessEnableProvider
                                                  .notifier)
                                              .state =
                                          contactlessLimit.contactlessStatus ==
                                              'ON';
                                      ref
                                          .read(isSwitchDataSavedProvider
                                              .notifier)
                                          .state = true;
                                    }
                                  });
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        IgnorePointer(
                                          ignoring: internationalLimit
                                                  .globalForeignCurrencyStatus ==
                                              'OFF',
                                          child: Container(
                                            decoration: CustomStyle.of(context)
                                                .getCBoxdecortion(),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                       Text(
                                                        'International Transaction',
                                                        style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                      ),
                                                      Switch(
                                                        value: ref.watch(
                                                            intTxnEnableProvider),
                                                        onChanged: (value) {
                                                          ref
                                                              .read(
                                                                  intTxnEnableProvider
                                                                      .notifier)
                                                              .state = value;
                                                        },
                                                        activeColor:
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary,
                                                        inactiveThumbColor:
                                                            Colors.grey,
                                                        inactiveTrackColor:
                                                            Colors
                                                                .grey.shade300,
                                                      )
                                                    ],
                                                  ),
                                                  CustomDivider(
                                                      dividerColor:
                                                          Colors.grey.shade300,
                                                      horizontalPadding: 0.0),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                       Text(
                                                        'Foreign E-Commerce',
                                                        style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                      ),
                                                      Switch(
                                                        value: ref.watch(
                                                            ecommerceTxnEnableProvider),
                                                        onChanged: (value) {
                                                          ref
                                                              .read(
                                                                  ecommerceTxnEnableProvider
                                                                      .notifier)
                                                              .state = value;
                                                        },
                                                        activeColor:
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary,
                                                        inactiveThumbColor:
                                                            Colors.grey,
                                                        inactiveTrackColor:
                                                            Colors
                                                                .grey.shade300,
                                                      )
                                                    ],
                                                  ),
                                                  CustomDivider(
                                                      dividerColor:
                                                          Colors.grey.shade300,
                                                      horizontalPadding: 0.0),
                                                  limitWidget(
                                                      'No of E-Com Transaciton(USD)',
                                                      '[DAILY]',
                                                      intTrnxCount,
                                                      internationalLimit
                                                          .dailyNoOfTxnMax!,
                                                      internationalLimit
                                                          .dailyNoOfTxnCurrent!,
                                                      isValue: false),
                                                  CustomDivider(
                                                    dividerColor:
                                                        Colors.grey.shade300,
                                                    horizontalPadding: 0.0,
                                                    verticalPadding: minHeight,
                                                  ),
                                                  limitWidget(
                                                      'Amount of E-Com Transaciton(USD)',
                                                      '[DAILY]',
                                                      intTrnxAmount,
                                                      internationalLimit
                                                          .dailyTxnAmountMax!,
                                                      internationalLimit
                                                          .dailyTxnAmountCurrent!),
                                                  Text(
                                                    'Note : ${internationalLimit.note}',
                                                    style: textSmall.copyWith(
                                                        fontSize: 12),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        Container(
                                          decoration: CustomStyle.of(context)
                                              .getCBoxdecortion(),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                     Text(
                                                      'POS Transactions',
                                                      style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                    ),
                                                    Text(
                                                      'Local/International',
                                                      style: textSmall.copyWith(
                                                        color: Theme.of(context)
                                                                .extension<
                                                                    CustomThemes>()
                                                                ?.textPrimary ??
                                                            Theme.of(context)
                                                                .colorScheme
                                                                .primary,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                CustomDivider(
                                                    dividerColor:
                                                        Colors.grey.shade300,
                                                    horizontalPadding: 0.0),
                                                limitWidget(
                                                    'No of POS Transaction',
                                                    '[DAILY]',
                                                    posTrnxCount,
                                                    posLimit.dailyNoOfTxnMax!,
                                                    posLimit
                                                        .dailyNoOfTxnCurrent!,
                                                    isValue: false),
                                                CustomDivider(
                                                  dividerColor:
                                                      Colors.grey.shade300,
                                                  horizontalPadding: 0.0,
                                                  verticalPadding: minHeight,
                                                ),
                                                limitWidget(
                                                    'Amount of POS Transaction',
                                                    '[Per Txn]',
                                                    posTrnxAmount,
                                                    posLimit.perTxnAmountMax!,
                                                    posLimit
                                                        .perTxnAmountCurrent!),
                                                Text(
                                                  'Note : ${posLimit.note}',
                                                  style: textSmall.copyWith(
                                                      fontSize: 12),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: minHeight,
                                        ),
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
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                     Text(
                                                      'Contactless Transaction',
                                                      style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                    ),
                                                    Text(
                                                      '',
                                                      style: textSmall.copyWith(color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ?? Theme.of(context).colorScheme.primary,
),
                              ),
                                                  ],
                                                ),
                                                CustomDivider(
                                                  dividerColor:
                                                      Colors.grey.shade300,
                                                  horizontalPadding: 0.0,
                                                  verticalPadding: 8.0,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                     Text(
                                                      'Contactless Transaction',
                                                      style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                                    ),
                                                    Switch(
                                                      value: ref.watch(
                                                          contactLessEnableProvider),
                                                      onChanged: (value) {
                                                        ref
                                                            .read(
                                                                contactLessEnableProvider
                                                                    .notifier)
                                                            .state = value;
                                                      },
                                                      activeColor:
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      inactiveThumbColor:
                                                          Colors.grey,
                                                      inactiveTrackColor:
                                                          Colors.grey.shade300,
                                                    )
                                                  ],
                                                ),
                                                Text(
                                                  'Note : ${contactlessLimit.note}',
                                                  style: textSmall.copyWith(
                                                      fontSize: 12),
                                                )
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  );
                                } else {
                                  return noDataFoundWidget(context, 
                                      selectedCardNo.isEmpty
                                          ? ''
                                          : limitData.globalResponse!
                                              .executionMessage!);
                                }
                              }),
                        ],
                      ),
                    ),
                  )),
                  CustomButton(
                    onPressed: selectedCardNo.isEmpty
                        ? null
                        : () => generateOTPForLimitUpdate(),
                    text: S.of(context).update,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Column limitWidget(String title, String period,
      TextEditingController controller, String maxValue, String currentValue,
      {isValue = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: minHeight,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
            ),
            Text(
              period,
              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
            ),
          ],
        ),
        SizedBox(
          height: minHeight,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    int? number = int.tryParse(value);
                    if (number != null && number > int.parse(maxValue)) {
                      // If the entered number is more than 1000, reset to 1000
                      controller.text = maxValue;
                      controller.selection = TextSelection.fromPosition(
                        TextPosition(offset: controller.text.length),
                      );
                    }
                  }
                },
                keyboardType: TextInputType.number,
                decoration:   InputDecoration(
                  labelText: 'Update Value',
                  labelStyle: textBody.copyWith(
                      color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                        width: 1.0),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                        width: 1.0),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  border: OutlineInputBorder(),
                  hintText: 'Update Value',
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                isValue ? 'Max : \$$maxValue' : 'Max : $maxValue',
                style: textSmall.copyWith(color: Colors.redAccent),
              ),
            ),
          ],
        ),
        Text(
          isValue ? 'Current : \$$currentValue' : 'Current : $currentValue',
          style: textSmall.copyWith(),
        ),
      ],
    );
  }

  //Generate OTP For Limit Update
  Future<void> generateOTPForLimitUpdate() async {
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }
    AppHelper.unfocus();
    AppHelper.showLoader(context, loader);

    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: await OTPPurposeTypeIdConstants.limitUpdateOtpPurpose
                .encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: await OTPPurposeTypeIdConstants.limitUpdateOtpID
                .toString()
                .encrypted(),
            isOTPForCardMobile: false,
            isResent: false,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: "",
            preTxn: null))
        .future);
    AppHelper.hideLoader(loader);

    if (response != null && response.globalResponse!.isValid!) {
      // AppHelper.of(context).showOTPBottomModal(this);
      List<NameValuePairModel> transferData = [
        NameValuePairModel(
            name: 'Card No',
            value: (await ref.read(selectedCardNoProvider).decrypted())
                .maskingCard()),
        NameValuePairModel(
          name: 'Intl Transaction Status',
          value: ref.read(intTxnEnableProvider) == true ? 'ON' : 'OFF',
        ),
        NameValuePairModel(
          name: 'Intl Ecommerce Status',
          value: ref.read(ecommerceTxnEnableProvider) == true ? 'ON' : 'OFF',
        ),
        NameValuePairModel(
          name: 'Contactless Status',
          value: ref.read(contactLessEnableProvider) == true ? 'ON' : 'OFF',
        ),
        NameValuePairModel(
            name: 'Intl Daily Count Limit',
            value: intTrnxCount.text.isEmpty
                ? internationalLimit.dailyNoOfTxnCurrent!
                : intTrnxCount.text),
        NameValuePairModel(
            name: 'Intl Daily Amount Limit',
            value: intTrnxAmount.text.isEmpty
                ? internationalLimit.dailyTxnAmountCurrent!
                : intTrnxAmount.text),
        NameValuePairModel(
            name: 'POS Daily Count Limit',
            value: posTrnxCount.text.isEmpty
                ? posLimit.dailyNoOfTxnCurrent!
                : posTrnxCount.text),
        NameValuePairModel(
            name: 'POS Per Txn Amount Limit',
            value: posTrnxAmount.text.isEmpty
                ? posLimit.perTxnAmountCurrent!
                : posTrnxAmount.text),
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

  @override
  void onCardSelect(SourceOrDestination sourceOrDestination,
      String selectedAccdNumber, int index) {
    ref.read(selectedCardNoProvider.notifier).state = selectedAccdNumber;
  }

  @override
  void onPaymentSelected(String paymentStandard) {}

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    AppHelper.unfocus();
    try {
      if (connectionStatus) {
        // ignore: use_build_context_synchronously
        AppHelper.showLoader(context, loader);

        CommonGlobalResponse response = await ref.read(cardLimitUpdateProvider(CardLimitUpdateRequestData(
                cardPAN: await ref.read(selectedCardNoProvider),
                intlTransactionStatus:
                    await (ref.read(intTxnEnableProvider) == true ? 'ON' : 'OFF')
                        .encrypted(),
                intlEcommerceStatus:
                    await (ref.read(intTxnEnableProvider) == true ? 'ON' : 'OFF')
                        .encrypted(),
                contactlessStatus:
                    await (ref.read(contactLessEnableProvider) == true ? 'ON' : 'OFF')
                        .encrypted(),
                intlDailyCountLimit: await (intTrnxCount.text.isEmpty
                        ? internationalLimit.dailyNoOfTxnCurrent!
                        : intTrnxCount.text)
                    .encrypted(),
                intlDailyAmountLimit: await (intTrnxAmount.text.isEmpty
                        ? internationalLimit.dailyTxnAmountCurrent!
                        : intTrnxAmount.text)
                    .encrypted(),
                posDailyCountLimit:
                    await (posTrnxCount.text.isEmpty ? posLimit.dailyNoOfTxnCurrent! : posTrnxCount.text).encrypted(),
                posPerTxnAmountLimit: await (posTrnxAmount.text.isEmpty ? posLimit.perTxnAmountCurrent! : posTrnxAmount.text).encrypted(),
                oTPServiceVerification: OTPServiceVerification(oTPGenerationReferenceCode: userOtpRefCode, purpose: await OTPPurposeTypeIdConstants.limitUpdateOtpPurpose.encrypted(), userOTPValue: await value.encrypted())))
            .future);

        AppHelper.hideLoader(loader);

        if (response.globalResponse!.isValid!) {
          final data = SuccessFailedDom(
              isSuccess: true,
              title: 'Card Limit Updated',
              message: 'Your Card Limit Update Request Placed Successfully',
              buttonType: ButtonType.home);
          Navigator.of(context)
              .pushNamed('/CommonSuccessFailedScreen', arguments: data);
        } else {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      }
    } catch (e) {
      AppHelper.hideLoader(loader);
    }
  }

  @override
  void resendOtp(ResendCallback callback) async {
    AppHelper.showLoader(context, loader);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: await OTPPurposeTypeIdConstants.limitUpdateOtpPurpose
                .encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: await OTPPurposeTypeIdConstants.limitUpdateOtpID
                .toString()
                .encrypted(),
            isOTPForCardMobile: false,
            isResent: true,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
            preTxn: null))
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
