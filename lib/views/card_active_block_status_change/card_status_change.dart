import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/common_widget/choose_card_widget.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/model/card_status_change_req_response.dart';
import 'package:mtb_smart_banking/views/card_active_block_status_change/model/card_summary_by_status_req_response.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';

/*
Implemented by Nadia Akbar Tumpa
*/

class CardStatusChangeWidget extends ConsumerStatefulWidget {
  CardStatusAction cardStatusAction;
  CardStatusChangeWidget({super.key, required this.cardStatusAction});

  @override
  ConsumerState<CardStatusChangeWidget> createState() =>
      _CardStatusChangeWidget();
}

class _CardStatusChangeWidget extends ConsumerState<CardStatusChangeWidget>
    implements CardSelectionCallbacks, OTPInputWidgetCallback {
  String selectedCardNumber = '';
  // String serviceType = "ALL";
  // String cardStatus = "ALL";
  String appSignature = "";
  CardSummaryByStatusResponseModel? cardSummaryResponse;
  late CardSummaryData selectedCardSummaryData;
  String cardProductNameStr = '';
  late OverlayEntry loader;
  String userOtpRefCode = '';
  String userOtpValue = '';
  String purpose = '';
  String changeStatus = '';
  String cardChangeStatusOtpId = '';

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

  @override
  Widget build(BuildContext context) {
    if (widget.cardStatusAction == CardStatusAction.CARD_BLOCK) {
      purpose = 'CARD_BLOCK';
      changeStatus = 'BLOCK';
      cardChangeStatusOtpId = '24';
    } else {
      purpose = 'CARD_ACTIVE';
      changeStatus = 'ACTIVE';
      cardChangeStatusOtpId = '60';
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
            extendedAppbar(
                context,
                widget.cardStatusAction == CardStatusAction.CARD_ACTIVE
                    ? 'Card Active'
                    : 'Card Block',
                false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(0.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ChooseCardypeSelectionWidget(
                        cardSelectionCallbacks: this,
                        cardStatusAction: widget.cardStatusAction),
                    const Spacer(),
                    if (widget.cardStatusAction == CardStatusAction.CARD_BLOCK)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'To reactivate or replace your card, please call 16219.',
                          style: textBody.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            onPressed: cardProductNameStr.isNotEmpty
                                ? () async {
                                    generateOtp(context);
                                  }
                                : null,
                            text: S.of(context).submit,
                            isDefault: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Future<void> onCardTypeSelection(CardSummaryData data) async {
    selectedCardSummaryData = data;
    selectedCardNumber = await data.accountNumber!.decrypted();
    setState(() {
      cardProductNameStr = data.accountType!;
    });
  }

  Future<void> generateOtp(context) async {
    //purpose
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
        purpose: await purpose.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await cardChangeStatusOtpId.encrypted(),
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
              name: 'Card ${changeStatus.toLowerCase()} for ',
              value: selectedCardSummaryData.maskedCard ?? ''),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      if (response != null && response.globalResponse != null) {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      } else {
        showCustomSnackBar(context, S.of(context).failed_process);
      }
    }
  }

  @override
  void onCancelOTP() {
    // TODO: implement onCancelOTP
  }

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    // TODO: implement onSubmitOTP
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    cardStatusChangeRequest();
  }

  Future<void> cardStatusChangeRequest() async {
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
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await purpose.encrypted());

    CardStatusChangeData reqData = CardStatusChangeData(
        cardNumber: await selectedCardNumber.encrypted(),
        status: changeStatus,
        reason: "",
        oTPServiceVerification: otpData);

    final resetChangeResponse =
        await ref.read(cardStatusChangeProvider(reqData).future);

    if (resetChangeResponse.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Card $changeStatus Successfully',
          message: resetChangeResponse.globalResponse!.executionMessage ?? "",
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      if (resetChangeResponse.globalResponse != null) {
        AppHelper.handleExecutionFailed(
            context, resetChangeResponse.globalResponse);
      } else {
        showCustomSnackBar(context, S.of(context).failed_process);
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
      AppHelper.handleExecutionFailed(context, response?.globalResponse);
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }
}

class CardModel {
  final String cardNumber;
  final String productName;
  final String cardHolderName;
  final String imageUrl;

  CardModel({
    required this.cardNumber,
    required this.productName,
    required this.cardHolderName,
    required this.imageUrl,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      cardNumber: json['cardNumber'],
      productName: json['productName'],
      cardHolderName: json['cardHolderName'],
      imageUrl: json['imageUrl'],
    );
  }
}

class CardProvider with ChangeNotifier {
  CardModel? _selectedCard;

  CardModel? get selectedCard => _selectedCard;

  void selectCard(CardModel card) {
    _selectedCard = card;
    notifyListeners();
  }
}

enum CardStatusAction { CARD_ACTIVE, CARD_BLOCK }
