/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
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
import 'package:mtb_smart_banking/views/accounts/models/add_account_models.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

class AddAccountView extends ConsumerStatefulWidget {
  const AddAccountView({super.key});

  @override
  ConsumerState<AddAccountView> createState() => _AddAccountViewState();
}

class _AddAccountViewState extends ConsumerState<AddAccountView>
    implements OTPInputWidgetCallback {
  final accountController = TextEditingController();
  final dobController = TextEditingController();

  bool _enableSubmit = false;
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
            extendedAppbar(context, "Add Account", false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Form(
                        onChanged: () => setState(() => _enableSubmit =
                            accountController.text.isNotEmpty &&
                                dobController.text.isNotEmpty),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: FormFieldStyle(
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(20),
                                  ],
                                  controller: accountController,
                                  label: S.of(context).account_number,
                                  hint: S.of(context).account_number,
                                  textInputType: TextInputType.number,
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: minHeight / 2,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: FormFieldStyle(
                                  controller: dobController,
                                  label: S.of(context).date_birth,
                                  textInputType: TextInputType.number,
                                  hint: "",
                                  readOnly: true,
                                  onTap: () {
                                    _executeCalender();
                                  },
                                  validator: (input) => input!.isEmpty
                                      ? S.of(context).fieldShouldNotBeEmpty
                                      : null,
                                  onChanged: (value) =>
                                      dobController.text = value,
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
                  ),
                  CustomButton(
                    text: S.of(context).submit,
                    onPressed: _enableSubmit
                        ? () async {
                            submitForm();
                          }
                        : null,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _executeCalender() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).extension<CustomThemes>()?.themeData ??
              ThemeData.light(),
          child: child ?? const Text(""),
        );
      },
    );
    if (pickedDate != null) {
      String formattedDate =
          DateFormat('dd-MMM-yyyy', "en_US").format(pickedDate);
      setState(() {
        dobController.text = formattedDate;
      });
    } else {
      Text(S.of(context).noDatePicked);
    }
  }

  Future<void> submitForm({isResent = false}) async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (connectionStatus) {
      AppHelper.showLoader(context, loader);

      CommonGlobalResponse response = await ref.read(accountValidationProvider(
              Tuple2(accountController.text.trim(), dobController.text.trim()))
          .future);

      AppHelper.hideLoader(loader);

      if (response.globalResponse != null &&
          response.globalResponse!.isValid!) {
        SendOTPData otpRequest = SendOTPData(
          purpose:
              await OTPPurposeTypeIdConstants.addAccountPurpose.encrypted(),
          oTPType: await AppHelper.getEncypted("1"),
          oTPId: await OTPPurposeTypeIdConstants.addAccountOtpID
              .toString()
              .encrypted(),
          isOTPForCardMobile: false,
          isResent: isResent,
          appsReferenceCode: await appSignature.encrypted(),
          oTPReferenceCode:
              userOtpRefCode.isNotEmpty ? userOtpRefCode : await ''.encrypted(),
          // preTxn: SendOTPPreTxn(
          //     drAccountNo: await sourceAccCardNo.encrypted(),
          //     drAccountType: await sourceType.encrypted(),
          //     crAccountNo: await destinationAccCardNo.encrypted(),
          //     amount: await paymentAmount.toString().encrypted(),
          //     txnType: await "Bill Payment".encrypted())
        );
        SendOTPRes? response =
            await ref.read(transferOTPProvider(otpRequest).future);
        AppHelper.hideLoader(loader);
        if (!isResent &&
            response != null &&
            response.globalResponse!.isValid!) {
          userOtpRefCode = response.data?.oTPReferenceCode ?? '';
          if (context.mounted) {
            ref.read(progressProvider.notifier).state = 0.0;
            ref.read(progressValueProvider.notifier).state = 120;
            AppHelper.of(context).showOTPInputDialog(this, [], userOtpRefCode);
          } else {
            AppHelper.handleExecutionFailed(context, response.globalResponse);
          }
        } else {
          AppHelper.handleExecutionFailed(context, response!.globalResponse);
        }
      } else {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    } else {
      showCustomSnackBar(context, S.of(context).no_internet);
    }
  }

  @override
  void onCancelOTP() {
    // TODO: implement onCancelOTP
  }

  @override
  void onSubmitOTP(String value, String refCode) {
    submitOtp(value, refCode);
  }

  @override
  void resendOtp(ResendCallback callback) {
    submitForm(isResent: true);
  }

  Future<void> submitOtp(String value, String refCode) async {
    AppHelper.showLoader(context, loader);
    final response = await ref.read(addAccountProvider(AddAccountReqData(
            accountNo: accountController.text.trim(),
            dateOfBirth: dobController.text.trim(),
            oTPServiceVerification: OTPServiceVerification(
                oTPGenerationReferenceCode: userOtpRefCode,
                purpose: await OTPPurposeTypeIdConstants.addAccountPurpose
                    .encrypted(),
                userOTPValue: await value.encrypted())))
        .future);
    AppHelper.hideLoader(loader);

    if (response.globalResponse != null && response.globalResponse!.isValid!) {
      showCustomSnackBar(context, S.of(context).add_account_success);
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/DashboardView',
        (Route<dynamic> route) => false,
      );
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }
}
