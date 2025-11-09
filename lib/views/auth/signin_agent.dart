// ignore_for_file: use_build_context_synchronously
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/util/constant.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/accounts/bottom_sheet/account_statement_bottomsheet.dart';
import 'package:mtb_smart_banking/views/auth/model/agent_model.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/auth/view_model/auth_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/product/model/product_model.dart';
import 'package:mtb_smart_banking/views/product/view_model/product_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SignInAgent extends ConsumerStatefulWidget {
  const SignInAgent({super.key});

  @override
  ConsumerState<SignInAgent> createState() => _SignInAgentState();
}

class _SignInAgentState extends ConsumerState<SignInAgent>
    implements OTPInputWidgetCallback, AccountStatementButtonCallback {
  final _formKey = GlobalKey<FormState>();
  bool _enableSubmit = false;
  late OverlayEntry loader;
  bool scrollTop = false;
  final mobController = TextEditingController();
  final passController = TextEditingController();
  String appSignature = "";
  String deviceId = "";
  String appVersion = "";

  var _passwordVisible = true;
  String userOtpRefCode = "";

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
    getBasicInfo();
  }

  Future<void> getBasicInfo() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    deviceId = await AppHelper.getDeviceIdentifier();
    appVersion = packageInfo.version;
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    double appHeight = AppBar().preferredSize.height;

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
      child: WillPopScope(
        onWillPop: () async {
          await AppHelper.platform.invokeMethod('sessionExpired', {'data': ''});
          return Future(() => false);
        },
        child: AnnotatedRegion<SystemUiOverlayStyle>(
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
              extendBodyBehindAppBar: false,
              backgroundColor: Theme.of(context)
                      .extension<CustomThemes>()
                      ?.backgroundColor ??
                  Colors.white,
              // appBar: AppBar(
              //   flexibleSpace: const Image(
              //     image: AssetImage('assets/shape.jpg'),
              //     // fit: BoxFit.cover,
              //   ),
              //   backgroundColor: Colors.transparent,
              //   elevation: 1,
              //   title: Text(S.of(context).title),
              //   actions: [
              //     IconButton(
              //         onPressed: () {
              //           Navigator.of(context).pushNamed('/LanguageSwitch');
              //         },
              //         icon: SvgPicture.asset(
              //           'assets/lang/ic_language.svg',
              //           width: 36,
              //           height: 36,
              //           color: Colors.white,
              //         ))
              //   ],
              // ),

              // bottomNavigationBar: BottomAppBar(
              //     elevation: 0,
              //     color: Colors.transparent,
              //     child: ),
              body: Column(
                children: [
                  extendedAppbar(
                    context,
                    S.of(context).title,
                    false,
                    actions: [
                      IconButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed('/LanguageSwitch');
                          },
                          icon: SvgPicture.asset(
                            'assets/lang/ic_language.svg',
                            width: 36,
                            height: 36,
                            color: Colors.white,
                          ))
                    ],
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(S.of(context).hello,
                                      style: textSemiLarge.copyWith(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 25)),
                                  Text(S.of(context).login_desc,
                                      style: textBody.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.textPrimary ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary)),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Form(
                                        key: _formKey,
                                        onChanged: () => setState(() =>
                                            _enableSubmit =
                                                _formKey.currentState != null &&
                                                    _formKey.currentState!
                                                        .validate()),
                                        child: Column(
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  height: appHeight,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    SvgPicture.asset(
                                                      'assets/svg/login.svg',
                                                      alignment:
                                                          Alignment.center,
                                                      height: 200,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: minHeight,
                                                ),
                                                FormFieldStyle(
                                                  controller: mobController,
                                                  inputFormatters: [
                                                    maskFormate,
                                                    LengthLimitingTextInputFormatter(
                                                        19),
                                                  ],
                                                  label: S
                                                      .of(context)
                                                      .agent_mobile_number,
                                                  hint: "+880 ___ ___ __ __",
                                                  hasBottomBorder: true,
                                                  contentPadding: 0,
                                                  textInputType:
                                                      TextInputType.number,
                                                  validator: (input) => input!
                                                          .isEmpty
                                                      ? S
                                                          .of(context)
                                                          .fieldShouldNotBeEmpty
                                                      : input.length < 19
                                                          ? S
                                                              .of(context)
                                                              .invalidNumber
                                                          : null,
                                                ),
                                                SizedBox(
                                                  height: minHeight,
                                                ),
                                                FormFieldStyle(
                                                  controller: passController,
                                                  label: S.of(context).password,
                                                  hint: S.of(context).password,
                                                  hasBottomBorder: true,
                                                  contentPadding: 0,
                                                  obcureText: _passwordVisible,
                                                  validator: (input) => input!
                                                          .isEmpty
                                                      ? S
                                                          .of(context)
                                                          .fieldShouldNotBeEmpty
                                                      : null,
                                                  suffixIcon: IconButton(
                                                    icon: Icon(
                                                      // Based on passwordVisible state choose the icon
                                                      _passwordVisible
                                                          ? Icons.visibility
                                                          : Icons
                                                              .visibility_off,
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.primaryAltarColor ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                    ),
                                                    onPressed: () {
                                                      // Update the state i.e. toogle the state of passwordVisible variable
                                                      setState(() {
                                                        _passwordVisible =
                                                            !_passwordVisible;
                                                      });
                                                    },
                                                  ),
                                                ),
                                                // SizedBox(
                                                //   height: minHeight,
                                                // ),
                                                // Align(
                                                //     alignment: Alignment.centerRight,
                                                //     child: Text(
                                                //         S.of(context).forgot_password,
                                                //         style: textBody.copyWith(
                                                //             color: Theme.of(context).colorScheme.primary,
                                                //             decoration: TextDecoration
                                                //                 .underline))),
                                                SizedBox(
                                                  height: minHeight * 2,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            MiniButton(
                              onPressed: _enableSubmit
                                  ? () async {
                                      submitForm(false);
                                    }
                                  : null,
                              text: S.of(context).sign_in.toUpperCase(),
                            ),
                            // Padding(
                            //   padding: const EdgeInsets.all(8.0),
                            //   child: Text(S.of(context).or),
                            // ),
                            // MiniButton(
                            //   onPressed: () async {
                            //     getProductInformation(0);
                            //   },
                            //   isDefault: false,
                            //   text: S.of(context).self_mode.toUpperCase(),
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    mobController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Future<void> onSubmitOTP(String value, String refCode) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      AppHelper.showLoader(context, loader);
      AgentLoginResponse response = await ref.read(agentDeviceAddProvider(
              AgentDeviceAddReqData(
                  handle: await mobController.text
                      .split(" ")[1]
                      .replaceAll("-", "")
                      .encrypted(),
                  password: await passController.text.encrypted(),
                  appsVersion: await appVersion.encrypted(),
                  appActivationCode: await deviceId.encrypted(),
                  oTPServiceVerification: OTPServiceVerification(
                      oTPGenerationReferenceCode: userOtpRefCode,
                      purpose: await "Agent Login".encrypted(),
                      userOTPValue: await value.encrypted())))
          .future);
      if (response.globalResponse != null) {
        if (response.globalResponse!.isValid! && response.data != null) {
          ref.read(agentInfoDataState.notifier).state = response.data!;
          getProductInformation(response.data!.companyID!, showLoader: false);
        } else {
          AppHelper.hideLoader(loader);
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      } else {
        AppHelper.hideLoader(loader);

        AppHelper.showSnackbar(context, S.of(context).no_internet);
      }
    }
  }

  Future<void> getProductInformation(int companyID,
      {bool showLoader = true}) async {
    if (showLoader) AppHelper.showLoader(context, loader);
    ref.read(companyIdState.notifier).state = companyID;
    ProductResponse productResponse =
        await ref.read(allProductProvider('$companyID').future);
    AppHelper.hideLoader(loader);
    if (productResponse.globalResponse.isValid! &&
        productResponse.data != null &&
        productResponse.data!.isNotEmpty) {
      List<ProductData> dataList = [];
      for (var i = 0; i < productResponse.data!.length; i++) {
        if (productResponse.data!.elementAt(i).products!.isNotEmpty) {
          dataList.add(productResponse.data!.elementAt(i));
        }
      }
      if (dataList.isNotEmpty) {
        passController.text = "";
        ref.read(productListDataState.notifier).state = dataList;
        Navigator.of(context).pushNamed('/Products');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Theme.of(context).colorScheme.primary,
            behavior: SnackBarBehavior.floating,
            content: Text(S.of(context).failed_load_info,
                style: textBody.copyWith(color: Colors.white))));
      }
    } else {
      AppHelper.handleExecutionFailed(context, productResponse.globalResponse);
    }
  }

  Future<void> submitForm(bool isResend) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      AppHelper.showLoader(context, loader);
      if (Platform.isAndroid) {
        appSignature = await AppHelper.appsSignatureCode();
      }
      ref.read(deviceIDStateProvider.notifier).state = deviceId;
      ref.read(encryptedTokenStateProvider.notifier).state =
          await '0,0,0'.encrypted();

      AgentLoginResponse response =
          await ref.read(agentLoginProvider(AgentLoginReqData(
        handle: await mobController.text
            .split(" ")[1]
            .replaceAll("-", "")
            .encrypted(),
        password: await passController.text.encrypted(),
        appsVersion: await appVersion.encrypted(),
        appSignature: await appSignature.encrypted(),
        appActivationCode: await deviceId.encrypted(),
      )).future);
      if (response.globalResponse != null) {
        if (response.globalResponse!.isValid!) {
          if (response.data!.oTPReferenceCode != null) {
            userOtpRefCode = response.data!.oTPReferenceCode!;
            AppHelper.hideLoader(loader);
            if (!isResend && context.mounted) {
              ref.read(progressProvider.notifier).state = 0.0;
              ref.read(progressValueProvider.notifier).state = 120;
              AppHelper.of(context)
                  .showOTPInputDialog(this, [], userOtpRefCode);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  behavior: SnackBarBehavior.floating,
                  content: Text(S.of(context).otp_sent_to,
                      style: textBody.copyWith(color: Colors.white))));
            }
          } else {
            ref.read(agentInfoDataState.notifier).state = response.data!;
            getProductInformation(response.data!.companyID!, showLoader: false);
          }
        } else {
          AppHelper.hideLoader(loader);
          AppHelper.handleExecutionFailed(context, response.globalResponse);
        }
      } else {
        AppHelper.hideLoader(loader);

        AppHelper.showSnackbar(context, S.of(context).no_internet);
      }
    }
  }

  @override
  void onCancelOTP() {
    Navigator.of(context).pop();
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(true);
  }

  @override
  void onDownloadPressed(String fromDate, String toDate) {
    // TODO: implement onDownloadPressed
  }

  @override
  void onViewPressed(String fromDate, String toDate) {
    // TODO: implement onViewPressed
  }
}
