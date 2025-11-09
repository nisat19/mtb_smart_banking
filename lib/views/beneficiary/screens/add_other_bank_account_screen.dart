/*
 * Created on Mon Oct 14 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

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
import 'package:mtb_smart_banking/views/mfs/model/save_delete_beneficiary_request.dart';
import 'package:mtb_smart_banking/views/mfs/view_model/mfs_transfer_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/school_fees/view_model/school_fees_view_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/other_bank_account_bank_info_widget.dart';
import 'package:tuple/tuple.dart';

import '../../auth/model/verify_otp.dart';

class AddOtherBankAccountScreen extends ConsumerStatefulWidget {
  const AddOtherBankAccountScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddOtherBankAccountScreenState();
}

class _AddOtherBankAccountScreenState
    extends ConsumerState<AddOtherBankAccountScreen>
    implements OtherBankInfoCallback, OTPInputWidgetCallback {
  //Variable Decleration
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController inputBeneficiaryAccountController =
      TextEditingController();
  final TextEditingController inputBeneficiaryNameController =
      TextEditingController();
  late FocusNode beneficiaryFieldFocus = FocusNode();
  String bankId = '';
  String bankCode = '';
  String branchId = '';
  String branchCode = '';
  String routingNo = '';
  final isBeneficiaryBankOkayProvider = StateProvider<bool>((ref) => false);
  String userOtpRefCode = "";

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
            extendedAppbar(context, 'Add Other A/C Beneficiary', false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: widgetTitle(context,'Beneficiary Account'),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration:
                                    CustomStyle.of(context).getCBoxdecortion(),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Form(
                                    key: formKey,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextFormField(
                                            controller:
                                                inputBeneficiaryAccountController,
                                            focusNode: beneficiaryFieldFocus,
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty ||
                                                  value.length < 11) {
                                                return 'Not valid  Account No';
                                              }
                                              return null;
                                            },
                                            decoration: const InputDecoration(
                                                hintText:
                                                    'Enter Valid Account No',
                                                ),
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(
                                                  21),
                                              FilteringTextInputFormatter.allow(
                                                  RegExp("[0-9]")),
                                            ]),
                                        SizedBox(
                                          height: minHeight,
                                        ),
                                        TextFormField(
                                          controller:
                                              inputBeneficiaryNameController,
                                          keyboardType: TextInputType.text,
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return 'Beneficiary Name Required';
                                            }
                                            return null;
                                          },
                                          decoration: const InputDecoration(
                                              hintText: 'Beneficiary Name',
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            OtherBankAccountBankInfoWidget(
                              otherBankInfoCallback: this,
                              isSaveAsShow: false,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  CustomButton(
                    onPressed: ref.watch(isBeneficiaryBankOkayProvider)
                        ? () {
                            if (formKey.currentState != null &&
                                formKey.currentState!.validate()) {
                              generateOTPForAddBeneficiary();
                            }
                          }
                        : null,
                    text: 'Save',
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //Generate OTP For Add Account  beneficiary
  Future<void> generateOTPForAddBeneficiary() async {
    AppHelper.unfocus();
    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);

    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: await OTPPurposeTypeIdConstants.addOtherBankAccOtpPurpose
                .encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: await OTPPurposeTypeIdConstants.addOtherBankAccOtpId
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
            name: 'Beneficiary Account No',
            value: inputBeneficiaryAccountController.text),
        NameValuePairModel(
          name: 'Beneficiary Name',
          value: inputBeneficiaryNameController.text,
        )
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
  void onOtherBankSelection(String bankId, String bankCode, String branchId,
      String branchCode, String routingNo) {
    this.bankId = bankId;
    this.bankCode = bankCode;
    this.branchId = branchId;
    this.branchCode = branchCode;
    this.routingNo = routingNo;

    ref.read(isBeneficiaryBankOkayProvider.notifier).state =
        bankId.isNotEmpty &&
            bankCode.isNotEmpty &&
            branchId.isNotEmpty &&
            routingNo.isNotEmpty;
  }

  @override
  void onSaveAsBeneficiary(bool isSaveAsBeneficiary, String nickName) {}

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) async {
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

    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: refCode,
        userOTPValue: await value.encrypted(),
        purpose: await OTPPurposeTypeIdConstants.addOtherBankAccOtpPurpose
            .encrypted());

    BeneficiaryRequestDataModel benDataModel = BeneficiaryRequestDataModel(
        beneficiaryFor: await 'OTHERBANKACCOUNT'.encrypted(),
        beneficiaryType: await 'ACCOUNT'.encrypted(),
        beneficiaryAccountNo:
            await inputBeneficiaryAccountController.text.encrypted(),
        beneficiaryAccountNickName:
            await inputBeneficiaryNameController.text.encrypted(),
        beneficiaryAccountName:
            await inputBeneficiaryNameController.text.encrypted(),
        beneficiaryMobileNo: '',
        beneficiaryEmailAddress: '',
        beneficiaryId: '',
        beneficiaryBankId: await bankId.encrypted(),
        beneficiaryBankCode: await bankCode.encrypted(),
        beneficiaryDistrictId: '',
        beneficiaryBranchId: await branchId.encrypted(),
        beneficiaryRoutingNo: await routingNo.encrypted(),
        beneficiaryIdentificationNo: '',
        beneficiaryServiceTypeId: '',
        beneficiaryStatus: '');

    BeneficiaryData bendata = BeneficiaryData(
        beneficiaryRequestDataModel: benDataModel,
        oTPServiceVerification: otpData);

    TokenData tokenData = TokenData();

    SaveOrDeleteBeneficiaryResponse? response = await ref.read(
        mfsBenSaveOrDeleteProvider(Tuple7(bendata, tokenData, '', '', '',
                await 'OTHERBANKACCOUNT'.encrypted(), 'Save'))
            .future);
    AppHelper.hideLoader(loader);

    if (response!.globalResponse!.isValid!) {
      final data = SuccessFailedDom(
          isSuccess: true,
          title: 'Beneficiary Added',
          message: 'Beneficiary Added Successfully',
          buttonType: ButtonType.home);
      Navigator.of(context)
          .pushNamed('/CommonSuccessFailedScreen', arguments: data);
    } else {
      AppHelper.handleExecutionFailed(context, response.globalResponse);
    }
  }

  @override
  void resendOtp(ResendCallback callback) async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    SendOTPRes? response = await ref.read(feesGetOTPProvider(SendOTPData(
            purpose: await OTPPurposeTypeIdConstants.addOtherBankAccOtpPurpose
                .encrypted(),
            oTPType: await '1'.encrypted(),
            oTPId: await OTPPurposeTypeIdConstants.addOtherBankAccOtpId
                .toString()
                .encrypted(),
            isOTPForCardMobile: false,
            isResent: true,
            appsReferenceCode: await AppHelper.appsReferenceCode(),
            oTPReferenceCode: userOtpRefCode,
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
