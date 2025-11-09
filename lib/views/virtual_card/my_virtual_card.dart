import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/virtual_card/common_virtual_card.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';
import 'package:mtb_smart_banking/views/virtual_card/view_model/virtual_card_view_model.dart';

class MyVirtualCard extends ConsumerStatefulWidget {
  const MyVirtualCard({super.key});

  @override
  ConsumerState<MyVirtualCard> createState() => _MyVirtualCardState();
}

class _MyVirtualCardState extends ConsumerState<MyVirtualCard>
    with OTPInputWidgetCallback {
  VirtualCardListRespData? data;
  late OverlayEntry loader;
  final cardPinController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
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
    final cardListProvider = ref.watch(virtualCardListProvider);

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
            extendedAppbar(context, S.of(context).my_virtual_card, false),
            Expanded(
              child: cardListProvider.when(data: (data) {
                if (data.data != null && data.data!.reversed.isNotEmpty) {
                  return ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: data.data!.reversed.length,
                      itemBuilder: (context, index) {
                        return virtualCardItem(
                            context, data.data!.elementAt(index));
                      });
                } else {
                  return Center(
                      child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        S.of(context).no_virtual_card,
                        style: textSemiMediumBold.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary),
                      ),
                      SizedBox(
                        height: minHeight,
                      ),
                      Text(S.of(context).no_virtual_card_details,
                          textAlign: TextAlign.center, style: textSmall),
                      SizedBox(
                        height: minHeight,
                      ),
                      Row(
                        children: [
                          const Spacer(),
                          Expanded(
                            flex: 5,
                            child: MiniButton(
                              text: S.of(context).apply_now,
                              onPressed: () {
                                Navigator.of(context)
                                    .pushNamed("/VirtualCardView");
                              },
                            ),
                          ),
                          const Spacer(),
                        ],
                      )
                    ],
                  ));
                }
              }, error: (Object error, StackTrace stackTrace) {
                return Center(
                    child: noDataFoundWidget(
                        context, S.of(context).failed_load_info));
              }, loading: () {
                return Center(
                    child: Lottie.asset("assets/json/ic_mtb_loader.json",
                        height: 150.0));
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget virtualCardItem(BuildContext context, VirtualCardListRespData data,
      {hasAction = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            singleVirtualCardItem(context, data),
            if (hasAction)
              Row(
                children: [
                  Expanded(
                    child: MiniButton(
                      text: "View Card",
                      onPressed: data.status != "INIT"
                          ? () {
                              showPINInputDialog(data);
                            }
                          : null,
                    ),
                  ),
                  Expanded(
                    child: MiniButton(
                      text: data.status == "INIT" ? "Activate" : "Active",
                      onPressed: data.status == "INIT"
                          ? () {
                              showCardActiveDialog(data);
                            }
                          : null,
                    ),
                  ),
                  Expanded(
                    child: MiniButton(
                      text: "Set PIN",
                      onPressed: data.status != "INIT"
                          ? () {
                              Navigator.of(context).pushNamed(
                                  "/VirtualCardPinChange",
                                  arguments: data);
                            }
                          : null,
                    ),
                  ),
                ],
              )
          ],
        ),
      ),
    );
  }

  showCardActiveDialog(VirtualCardListRespData data) {
    showDialog(
        context: context,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Scaffold(
                backgroundColor: Colors.transparent,
                body: Center(
                  child: Wrap(
                    children: [
                      Container(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.backgroundColor ??
                            Colors.white,
                        padding: const EdgeInsets.all(8.0),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(8.0),
                                decoration: CustomStyle.of(context)
                                    .getCBoxdecortion()
                                    .copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary),
                                child: Text(
                                  S.of(context).your_card_ready,
                                  style: textSemiMediumBold.copyWith(
                                      color: Colors.white),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Text(
                                  "Card: ${data.cardNum!}",
                                  style: textMedium.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Text(
                                    S.of(context).active_card_now,
                                    style: textLarge.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: MiniButton(
                                      text: S.of(context).cancel,
                                      isDefault: false,
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: MiniButton(
                                      text: S.of(context).active_now,
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        this.data = data;
                                        submitActiveCard(false);
                                      },
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ));
  }

  Future<void> submitActiveCard(bool isResend) async {
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    AppHelper.showLoader(context, loader);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: OTPPurposeTypeIdConstants.virtualCardPurpose,
            oTPType: await AppHelper.getEncypted("1"),
            oTPId: OTPPurposeTypeIdConstants.virtualCardOtpId.toString(),
            isOTPForCardMobile: false,
            isResent: isResend,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode.isNotEmpty
                ? userOtpRefCode
                : await ''.encrypted()))
        .future);
    AppHelper.hideLoader(loader);

    if (!isResend && response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      ref.read(progressProvider.notifier).state = 0.0;
      ref.read(progressValueProvider.notifier).state = 120;
      AppHelper.of(context)
          .showOTPInputDialog(this, [], response.data!.oTPReferenceCode!);
    } else {
      if (response != null && response.globalResponse != null) {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      } else {
        showCustomSnackBar(context, S.of(context).failed_process);
      }
    }
  }

  showPINInputDialog(VirtualCardListRespData data) {
    showDialog(
        context: context,
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Wrap(
                        children: [
                          Text(
                            "Enter 4 digit PIN",
                            style: textSemiMediumBold.copyWith(
                                color: Theme.of(context).colorScheme.primary),
                          ),
                          SizedBox(
                            height: minHeight / 2,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 32),
                            child: Form(
                              key: _formKey,
                              child: TextFormField(
                                controller: cardPinController,
                                showCursor: true,
                                textInputAction: TextInputAction.done,
                                textAlign: TextAlign.center,
                                maxLength: 4,
                                autofocus: true,
                                keyboardType: TextInputType
                                    .number, // Platform.isIOS ? const TextInputType.numberWithOptions( signed: true, decimal: true) : TextInputType.number
                                cursorColor:
                                    Theme.of(context).colorScheme.primary,
                                style: textBody.copyWith(
                                    letterSpacing: 8,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.bold),
                                autofillHints: const [
                                  AutofillHints.oneTimeCode
                                ],
                                validator: (input) =>
                                    input == null || input.isEmpty
                                        ? S.of(context).fieldShouldNotBeEmpty
                                        : null,
                                obscureText: true,
                                decoration: InputDecoration(
                                  hintText: S.of(context).enter_pin,
                                  hintStyle: textBody.copyWith(
                                      letterSpacing: 0,
                                      color: AppColor.gray,
                                      fontWeight: FontWeight.normal),
                                ),
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                  child: MiniButton(
                                text: S.of(context).cancel,
                                isDefault: false,
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              )),
                              Expanded(
                                  child: MiniButton(
                                text: S.of(context).confirm,
                                isDefault: true,
                                onPressed: () {
                                  if (_formKey.currentState != null &&
                                      _formKey.currentState!.validate()) {
                                    Navigator.of(context).pop();
                                    getVirtualCardDetail(
                                        data, cardPinController.text.trim());
                                  }
                                },
                              )),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ));
  }

  Future<void> getVirtualCardDetail(
      VirtualCardListRespData data, String cardPin) async {
    AppHelper.showLoader(context, loader);
    VirtualCardDetailResp response =
        await ref.read(virtualCardDetailProvider(VirtualCardDetailReqData(
      cardNum: await data.cardNum!.encrypted(),
      clientId: await data.clientId!.encrypted(),
      pin: await cardPin.encrypted(),
      rePin: await cardPin.encrypted(),
    )).future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null &&
        response.globalResponse!.isValid! &&
        response.data != null) {
      cardPinController.text = "";
      showModalBottomSheet(
          context: context,
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          isDismissible: true,
          enableDrag: true,
          isScrollControlled: true,
          builder: (context) => Padding(
                padding: MediaQuery.of(context).viewInsets,
                child: Wrap(
                  children: [
                    virtualCardItem(context, response.data!, hasAction: false),
                  ],
                ),
              ));
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void onCancelOTP() {}

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    AppHelper.showLoader(context, loader);
    CommonGlobalResponse response = await ref.read(activeVirtualCardProvider(
            VirtualCardActiveReqData(
                details: Details(
                    cardNum: await data!.cardNum!.encrypted(),
                    customerCode: await data!.clientId!.encrypted()),
                otpInfo: OtpInfo(
                    oTPGenerationReferenceCode: refCode,
                    purpose: await OTPPurposeTypeIdConstants.virtualCardPurpose
                        .encrypted(),
                    userOTPValue: await value.encrypted())))
        .future);
    AppHelper.hideLoader(loader);
    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: S.of(context).active_card_success,
          message: S.of(context).active_card_success,
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitActiveCard(true);
  }
}
