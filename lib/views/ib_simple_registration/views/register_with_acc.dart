import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/registration_mobile_verification_req_res.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/model/self_reg_account_model.dart';
import 'package:mtb_smart_banking/views/ib_simple_registration/view_model/simple_registration_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class RegisterWithAcc extends ConsumerStatefulWidget {
  const RegisterWithAcc({super.key});

  @override
  ConsumerState<RegisterWithAcc> createState() => _RegisterWithAccState();
}

class _RegisterWithAccState extends ConsumerState<RegisterWithAcc> {
  final accountController = TextEditingController();
  final dobController = TextEditingController();
  bool _enableSubmit = false;
  late OverlayEntry loader;
  String appSignature = '';
  var userOtpRefCode = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
              Colors.white,
      body: Column(
        children: [
          extendedAppbar(
              context, S.of(context).register_with_account, false),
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
                              onChanged: (value) => dobController.text = value,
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
          ))
        ],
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

  Future<void> submitForm() async {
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

    String uniqueRegistrationNo = AppHelper.generateUniqueId();
    final verifyResponse =
        await ref.read(selfRegVerifyAccountProvider(SelfRegVerifyAccountReqData(
      accountNumber: await accountController.text.encrypted(),
      selfRegistrationReferenceNo: await uniqueRegistrationNo.encrypted(),
      dateOfBirth: await dobController.text.encrypted(),
      userIPAddress: await AppHelper.printIps(true),
      registrationBy: await 'Account'.encrypted(),
      operatingSystem: Platform.isAndroid ? 'Android' : 'IOS',
      browser: Platform.isAndroid ? 'Android' : 'IOS',
    )).future);
    AppHelper.hideLoader(loader);

    if (verifyResponse.globalResponse!.isValid!) {
      ref.read(selfRegVerifyDataState.notifier).state = verifyResponse.data!;
      SelfRegVerifyMobileRequestData data = SelfRegVerifyMobileRequestData(
          otpRefNum: verifyResponse.data!.otpRefNum,
          selfRegistrationReferenceNo: uniqueRegistrationNo);
      Navigator.of(context).pushNamed('/RegisterValidateOtp', arguments: data);
    } else {
      AppHelper.handleExecutionFailed(context, verifyResponse.globalResponse);
    }
  }
}
