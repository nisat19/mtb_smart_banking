import 'dart:developer';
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
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/binimoy/model/binimoy_model.dart';
import 'package:mtb_smart_banking/views/binimoy/view_model/binimoy_view_model.dart';
import 'package:mtb_smart_banking/views/dashboard/models/dashboard_item.dart';
import 'package:mtb_smart_banking/views/dashboard/views/dashboard_common.dart';
import 'package:mtb_smart_banking/views/microsite/models/microsite_models.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/dom/transfer_type_dom.dart';
import 'package:tuple/tuple.dart';

class BinimoyMenu extends ConsumerStatefulWidget {
  // Vid, Mobile, Type
  Tuple3<String, String, String> services;
  BinimoyMenu({super.key, required this.services});

  @override
  ConsumerState<BinimoyMenu> createState() => _BinimoyMenuState();
}

class _BinimoyMenuState extends ConsumerState<BinimoyMenu>
    with BinimoyRegistrationCallBack, OnMenuSelectionCallback {
  late OverlayEntry loader;
  String appSignature = '';
  var userOtpRefCode = '';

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
            extendedAppbar(context, S.of(context).bininmoy, false),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        "assets/binimoy/binimoy_header.jpeg",
                        width: MediaQuery.of(context).size.width / 2,
                      ),
                    ),
                    SizedBox(
                      height: minHeight,
                    ),
                    Container(
                      decoration: CustomStyle.of(context).getCBoxdecortion(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            widgetTitleBold(context, "Fund Transfer"),
                            Row(
                              children: [
                                Expanded(
                                  child: DashboardCommon.of(ref, null)
                                      .dashboardItemView(
                                          context,
                                          DashboardItem(
                                              name: "Direct Pay",
                                              image:
                                                  "assets/binimoy/direct_pay.svg",
                                              route: "/BinimoyDirectPayScreen",
                                              serviceType: "INTERNAL"),
                                          false,
                                          false),
                                ),
                                Expanded(
                                  child: DashboardCommon.of(ref, null)
                                      .dashboardItemView(
                                          context,
                                          DashboardItem(
                                              name: "Request to Pay",
                                              image:
                                                  "assets/svg/ic_other_bank.svg",
                                              route:
                                                  "/BinimoyRequestToPayRequestScreen",
                                              serviceType: "INTERNAL"),
                                          false,
                                          false),
                                ),
                                Expanded(
                                  child: DashboardCommon.of(ref, null)
                                      .dashboardItemView(
                                          context,
                                          DashboardItem(
                                              name: "Pending RTP",
                                              image:
                                                  "assets/binimoy/pending_rtp.svg",
                                              route:
                                                  "/BinimoyRequestToPayResponseScreen",
                                              serviceType: "INTERNAL"),
                                          false,
                                          false),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: minHeight,
                    ),
                    Container(
                      decoration: CustomStyle.of(context).getCBoxdecortion(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            widgetTitleBold(context, "Profile Management"),
                            Row(children: [
                              Expanded(
                                child: DashboardCommon.of(ref, null)
                                    .dashboardItemView(
                                        context,
                                        DashboardItem(
                                            name: "User Profile",
                                            image:
                                                "assets/binimoy/user_profile.svg",
                                            route: "/BinimoyProfile",
                                            serviceType: "INTERNAL"),
                                        false,
                                        false),
                              ),
                              Expanded(
                                child: DashboardCommon.of(ref, null)
                                    .dashboardItemView(
                                        context,
                                        DashboardItem(
                                            name: "Account Management",
                                            image:
                                                "assets/binimoy/acc_mngt.svg",
                                            route:
                                                "/BinimoyAccountSettingsScreen",
                                            serviceType: "INTERNAL",
                                            contentName: widget.services),
                                        false,
                                        false),
                              ),
                              Expanded(
                                child: DashboardCommon.of(ref, null)
                                    .dashboardItemView(
                                        context,
                                        DashboardItem(
                                            name: "Device Registration",
                                            image:
                                                "assets/binimoy/device_registration.svg",
                                            route:
                                                "/BinimoyRegisterDeviceScreen",
                                            serviceType: "INTERNAL",
                                            contentName: widget.services),
                                        false,
                                        false),
                              ),
                            ]),
                            Row(
                              children: [
                                Expanded(
                                  child: DashboardCommon.of(ref, this)
                                      .dashboardItemView(
                                          context,
                                          DashboardItem(
                                              name: "Pin Management",
                                              image:
                                                  "assets/binimoy/pin_mngt.svg",
                                              route: "",
                                              serviceType: "INTERNAL",
                                              items: [
                                                TransferTypeResponseData(
                                                  name: "Reset PIN",
                                                  image:
                                                      "assets/svg/ic_pin_generation.svg",
                                                  serviceType:
                                                      "BINIMOY_RESET_PIN",
                                                ),
                                                TransferTypeResponseData(
                                                  name: "Change PIN",
                                                  image:
                                                      "assets/svg/ic_pin_generation.svg",
                                                  serviceType:
                                                      "BINIMOY_CHANGE_PIN",
                                                ),
                                                TransferTypeResponseData(
                                                  name: "",
                                                  image: "",
                                                  serviceType: "",
                                                  serviceUrl: "",
                                                ),
                                              ]),
                                          false,
                                          false),
                                ),
                                Expanded(
                                  child: DashboardCommon.of(ref, null)
                                      .dashboardItemView(
                                          context,
                                          DashboardItem(
                                              name: "",
                                              image: "",
                                              route: "",
                                              serviceType: ""),
                                          false,
                                          false),
                                ),
                                Expanded(
                                  child: DashboardCommon.of(ref, null)
                                      .dashboardItemView(
                                          context,
                                          DashboardItem(
                                              name: "",
                                              image: "",
                                              route: "",
                                              serviceType: ""),
                                          false,
                                          false),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: minHeight,
                    ),
                    Container(
                      decoration: CustomStyle.of(context).getCBoxdecortion(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            widgetTitleBold(context, "Additional Features"),
                            Row(
                              children: [
                                Expanded(
                                  child: DashboardCommon.of(ref, null)
                                      .dashboardItemView(
                                          context,
                                          DashboardItem(
                                              name: "Beneficiary Management",
                                              image:
                                                  "assets/binimoy/benef_mngt.svg",
                                              route: "/BinimoyBeneficiary",
                                              serviceType: "INTERNAL"),
                                          false,
                                          false),
                                ),
                                Expanded(
                                  child: DashboardCommon.of(ref, null)
                                      .dashboardItemView(
                                          context,
                                          DashboardItem(
                                              name: "Transaction History",
                                              image:
                                                  "assets/binimoy/trans_history.svg",
                                              route: "/BinimoyTransHistory",
                                              serviceType: "INTERNAL"),
                                          false,
                                          false),
                                ),
                                Expanded(
                                  child: DashboardCommon.of(ref, null)
                                      .dashboardItemView(
                                          context,
                                          DashboardItem(
                                              name: "About Binimoy",
                                              image:
                                                  "assets/svg/ic_binimoy.svg",
                                              route:
                                                  "https://mbank.mutualtrustbank.com/ibmwtcs/html/binimoy.html",
                                              serviceType: "INAPP_BROWSE"),
                                          false,
                                          false),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: minHeight,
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

  Future<void> binimoyChangePIN(
      BuildContext context, String vid, String mobile) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      determinePosition().then((value) {
        getBinimoyWebSDKResource(
            context,
            loader,
            ref,
            vid,
            mobile,
            value.latitude.toStringAsFixed(6),
            value.longitude.toStringAsFixed(6),
            "",
            "",
            "4",
            this,
            needPop: false);
      }).catchError((error) {
        showDialog(
            context: context,
            builder: (context) => Padding(
                  padding: MediaQuery.of(context).viewInsets,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: CustomStyle.of(context).getCBoxdecortion(),
                        padding: const EdgeInsets.all(8.0),
                        child: Wrap(
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: Text(
                                error,
                                style: textSemiMediumBold.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                              ),
                            ),
                            SizedBox(
                              height: minHeight,
                            ),
                            Row(
                              children: [
                                const Spacer(),
                                Expanded(
                                  flex: 3,
                                  child: MiniButton(
                                    text: S.of(context).close,
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                ),
                                const Spacer(),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ));
      });
    } else {
      showCustomSnackBar(context, S.of(context).no_internet);
    }
  }

  @override
  void setRegistrationValue(String value, String senderVid, bool isSender) {
    if (isSender) {
      doChangePIN(value);
    } else {
      showCustomSnackBar(
          context, value.isNotEmpty ? value : S.of(context).failed_load_info);
    }
  }

  @override
  Future<void> onMenuSelected(String type) async {
    switch (type) {
      case "BINIMOY_RESET_PIN":
        AppHelper.showLoader(context, loader);
        BinimoyResetPINResp response =
            await ref.read(binimoyResetPINProvider.future);
        AppHelper.hideLoader(loader);
        if (response.globalResponse?.isValid ?? false) {
          final data = SuccessFailedDom(
              isSuccess: true,
              title: 'PIN Reset Successfully',
              message:
                  'Your temporary pin is ${response.iDTPPin}.Change it from PIN Change menu. \n\n For any urgent support please contact with us at 16219. We are 24/7 open to help you',
              buttonType: ButtonType.home);
          Navigator.of(context)
              .popAndPushNamed('/CommonSuccessFailedScreen', arguments: data);
        } else {
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
        break;
      case "BINIMOY_CHANGE_PIN":
        binimoyChangePIN(context, widget.services.item1, widget.services.item2);
        break;
      default:
        break;
    }
  }

  Future<void> doChangePIN(String value) async {
    AppHelper.showLoader(context, loader);
    BinimoyChangePINResp response =
        await ref.read(binimoyChangePINProvider(BinimoyChangePINReq(
      oTPServiceVerification: OTPServiceVerification(
          oTPGenerationReferenceCode: await "refNo".encrypted(),
          purpose: await "purpose".encrypted(),
          userOTPValue: await "userOtp".encrypted()),
      deviceId: value,
      virtualId: widget.services.item1,
    )).future);
    AppHelper.hideLoader(loader);

    final data = SuccessFailedDom(
        isSuccess: true,
        title:
            'PIN Change ${response.isValid ?? false ? 'Successful' : 'Failed'}',
        message: response.executionMessage ?? S.of(context).failed_load_info,
        buttonType: ButtonType.home);
    Navigator.of(context)
        .popAndPushNamed('/CommonSuccessFailedScreen', arguments: data);
  }
}
