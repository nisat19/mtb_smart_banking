// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: use_build_context_synchronously
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/gradient_text.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/cards/card_pan_check.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

class CardAvailable extends ConsumerStatefulWidget {
  const CardAvailable({
    super.key,
  });

  @override
  ConsumerState<CardAvailable> createState() => _CardAvailableState();
}

class _CardAvailableState extends ConsumerState<CardAvailable>
    implements OTPInputWidgetCallback, CardPannCheckCallback {
  late OverlayEntry loader;
  late AvailableCardData item;
  String userOtpRefCode = '';
  String userOtpValue = '';
  // List<List<Color>> colors = [];

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final availableCardListProvider = ref.watch(availableCardsProvider);
    SizeConfig().init(context);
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
              extendedAppbar(context, S.of(context).available_cards, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: availableCardListProvider.when(data: (data) {
                        if (data.globalResponse!.isValid! &&
                            data.data != null &&
                            data.data!.isNotEmpty) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: data.data!.length,
                                itemBuilder: (context, index) {
                                  // if (colors.length != data.data!.length) {
                                  //   colors.add(AppHelper.colors.elementAt(Random()
                                  //       .nextInt(AppHelper.colors.length)));
                                  // }
                                  return cardItem(
                                    data.data![index],
                                    [
                                      Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.listCardPrimary ??
                                          Theme.of(context).colorScheme.primary,
                                      Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.listCardSecondary ??
                                          Theme.of(context).colorScheme.primary,
                                    ],
                                  );
                                }),
                          );
                        } else {
                          return AppHelper.of(context).emptyView();
                        }
                      }, error: (Object error, StackTrace stackTrace) {
                        return Center(child: Text(error.toString()));
                      }, loading: () {
                        return builderLoader(MediaQuery.of(context).size.height,
                            MediaQuery.of(context).size.width);
                      }),
                    ),
                    CustomButton(
                      onPressed: () async {
                        Navigator.of(context).popAndPushNamed('/DashboardView');
                      },
                      text: S.of(context).home,
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Widget cardItem(AvailableCardData item, List<Color> colors) {
    return InkWell(
      onTap: () async {
        // await sendOTP(item);
        ref.read(errorMsgProvider.notifier).state = "";
        String cardPan = await item.cardPan!.decrypted();
        showDialog(
            context: context,
            builder: (context) => Padding(
                  padding: MediaQuery.of(context).viewInsets,
                  child: CardPanCheckModal(
                    callback: this,
                    data: item,
                    cardPanNumber: cardPan,
                  ),
                ));
      },
      child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                  border: Border.all(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.listCardBorder ??
                          Theme.of(context).colorScheme.primary,
                      width: 1),
                  borderRadius: const BorderRadius.all(Radius.circular(
                      5))), // Adds a gradient background and rounded corners to the container
              child: IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                            child: GradientText(
                              item.cardProduct ?? "",
                              style: textBodyBold,
                              gradient: LinearGradient(
                                  colors: [
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.neoBasePrimary ??
                                        Theme.of(context).colorScheme.primary,
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.neoBaseSecondary ??
                                        Theme.of(context).colorScheme.primary,
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter),
                            ),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Text(item.maskedPan ?? "",
                              style: textSmallBold.copyWith(
                                letterSpacing: 3,
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.listCardTextPrimary ??
                                    Theme.of(context).colorScheme.primary,
                              )),
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(item.nameOnCard ?? "".toUpperCase(),
                                  style: textBody.copyWith(
                                    color: Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.viewForBalanceColor ??
                                        Colors.white,
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppHelper.getOrgIcon(context, item.cardVendor ?? ""),
                        Text(item.cardType ?? "",
                            style: textBody.copyWith(
                                color: Colors.white, letterSpacing: 0.5))
                      ],
                    )
                  ],
                ),
              ))),
    );
  }

  Future<void> sendOTP(AvailableCardData item) async {
    AppHelper.showLoader(context, loader);

    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: "ADD_SELF_CARD",
            oTPType: await AppHelper.getEncypted("1"),
            oTPId: "10",
            isOTPForCardMobile: true,
            isResent: false,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: "",
            preTxn: SendOTPPreTxn(
                drAccountNo: item.cardPan,
                drAccountType: await "CARD".encrypted(),
                amount: "0",
                txnType: "")))
        .future);
    AppHelper.hideLoader(loader);
    this.item = item;
    if (response != null && response.globalResponse!.isValid!) {
      // AppHelper.of(context).showOTPBottomModal(this);
      List<NameValuePairModel> transferData = [];
      userOtpRefCode = response.data!.oTPReferenceCode!;

      ref.read(progressProvider.notifier).state = 0.0;
      ref.read(progressValueProvider.notifier).state = 120;
      AppHelper.of(context)
          .showOTPInputDialog(this, transferData, userOtpRefCode);
    } else {
      showCustomSnackBar(context, S.of(context).failed_process);
    }
  }

  @override
  void onCancelOTP() {}

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    userOtpValue = value;

    AppHelper.showLoader(context, loader);
    CommonGlobalResponse response = await ref.read(addSelfCardProvider(Tuple2(
            item,
            OTPServiceVerification(
                oTPGenerationReferenceCode: refCode,
                purpose: "ADD_SELF_CARD",
                userOTPValue: value)))
        .future);
    AppHelper.hideLoader(loader);
    AppHelper.handleExecutionFailed(context, response.globalResponse);
    Navigator.of(context).pop();
  }

  @override
  Future<void> resendOtp(ResendCallback callback) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    ref.read(otpDataStateProvider).isResent = true;
    ref.read(otpDataStateProvider).oTPReferenceCode = userOtpRefCode;

    AppHelper.showLoader(context, loader);

    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: "ADD_SELF_CARD",
            oTPType: await AppHelper.getEncypted("1"),
            oTPId: "10",
            isOTPForCardMobile: true,
            isResent: true,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode.isNotEmpty
                ? userOtpRefCode
                : await ''.encrypted(),
            preTxn: SendOTPPreTxn(
                drAccountNo: item.cardPan,
                drAccountType: await "CARD".encrypted(),
                amount: "0",
                txnType: "")))
        .future);
    AppHelper.hideLoader(loader);
    if (response!.globalResponse!.isValid!) {
      callback.resendAction();
    }

    if (response.data != null) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
    }
  }

  @override
  void onPanSubmit(AvailableCardData item) {
    this.item = item;
    sendOTP(item);
  }
}
