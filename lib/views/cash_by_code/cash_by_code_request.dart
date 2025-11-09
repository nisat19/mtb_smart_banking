import 'dart:io';

import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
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
import 'package:mtb_smart_banking/views/beneficiary_common/mfs_beneficiary_add_widget.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/cards/view_models/card_view_model.dart';
import 'package:mtb_smart_banking/views/cash_by_code/common_widget/cash_by_code_commons.dart';
import 'package:mtb_smart_banking/views/mfs/contact_list.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transaction_limits/viewmodels/transaction_limit_viewmodel.dart';
import 'package:mtb_smart_banking/views/transfer/commons/amount_picker_widget.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';
import 'package:tuple/tuple.dart';

import 'model/cash_by_code_generate_request.dart';

/*
Implemented by Nadia Akbar Tumpa
*/

class CashByCodeRequest extends ConsumerStatefulWidget {
  const CashByCodeRequest({super.key});

  @override
  ConsumerState<CashByCodeRequest> createState() => _CashByCodeRequest();
}

class _CashByCodeRequest extends ConsumerState<CashByCodeRequest>
    implements
        CardSelectionCallbacks,
        OTPInputWidgetCallback,
        CashByCodeStringValueSelectionCallback,
        ContactSelectionCallbacks {
  String selectedAmount = '';
  String cardProductNameStr = '';
  String selectedCardNumber = '';
  late CardSummaryData selectedCardSummaryData;
  late CardSummaryData selectedCardData;
  String userOtpRefCode = '';
  String userOtpValue = '';
  String appSignature = "";
  List<String> amountList = [];
  String cashByCodeAmount = '';
  TextEditingController benMobController = TextEditingController();
  TextEditingController benNameController = TextEditingController();
  TextEditingController benAddressController = TextEditingController();
  final remarksController = TextEditingController();
  String beneficiaryMoblineNo = '';
  String beneficiaryName = '';
  String generatedCode = '';

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    if (Platform.isAndroid) {
      getSignature();
    }
    super.initState();

    cashByPullLimitLoadFromRemote();
  }

  Future<void> cashByPullLimitLoadFromRemote() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      }
      return;
    }
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    final cardLimitDetails =
        await ref.read(transactionLimitProvider('21').future);
    AppHelper.hideLoader(loader);
    if (cardLimitDetails.globalResponse!.isValid! &&
        cardLimitDetails.data != null) {
      final cashByCodeData = cardLimitDetails.data!;
      prepareAmountForCash(
          double.parse(cashByCodeData.singleTransactionMaxAmount!));
    }
  }

  void prepareAmountForCash(double amount) {
    int actualAmount = amount.toInt();
    int amountMultiplier = actualAmount ~/ 500;

    for (int i = 1; i <= amountMultiplier; i++) {
      amountList.add((i * 500).toString());
    }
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
            extendedAppbar(context, S.of(context).cash_by_code, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ChooseCardListUsingServiceTypeWidget(
                                cardSelectionCallbacks: this),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CashByCodeStringValueSelection(
                                  title: 'Amount',
                                  valueList: amountList,
                                  callback: this),
                            ),
                            if (selectedAmount != "")
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: CustomStyle.of(context)
                                      .getCBoxdecortion(),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: minHeight,
                                      ),
                                      FormFieldStyle(
                                        controller: benMobController,
                                        inputFormatters: [
                                          LengthLimitingTextInputFormatter(12),
                                        ],
                                        label: S
                                            .of(context)
                                            .beneficiary_mobile_number,
                                        hint: "01 ___ ___ __ __",
                                        textInputType: TextInputType.number,
                                        suffixIcon: IconButton(
                                            icon: Icon(Icons.phone,
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.primaryAltarColor ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                            onPressed: () async {
                                              if (Platform.isIOS) {
                                                List<Contact> data =
                                                    await fetchContactsiOS();
                                                if (isGrantedForiOS) {
                                                  AppHelper.of(context)
                                                      .showContactBottomModal(
                                                          this, data, []);
                                                } else {
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return const AlertDialog(
                                                          content: Text(
                                                              'Not getting contact permission'),
                                                        );
                                                      });
                                                }
                                              } else {
                                                List<Contact> data =
                                                    await fetchContactsAndroid();

                                                if (isGrantedForAndroid) {
                                                  AppHelper.of(context)
                                                      .showContactBottomModal(
                                                          this, [], data);
                                                } else {
                                                  showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return const AlertDialog(
                                                          content: Text(
                                                              'Not getting contact permission'),
                                                        );
                                                      });
                                                }
                                              }
                                            }),
                                        validator: (input) => input!.isEmpty
                                            ? S
                                                .of(context)
                                                .fieldShouldNotBeEmpty
                                            : input.length < 11
                                                ? S.of(context).invalidNumber
                                                : null,
                                      ),
                                      CustomDivider(
                                        dividerColor: Colors.grey.shade300,
                                        horizontalPadding: 0,
                                        verticalPadding: 8.0,
                                      ),
                                      Wrap(
                                        children: [
                                          FormFieldStyle(
                                            controller: benNameController,
                                            label:
                                                S.of(context).beneficiary_name,
                                            hint: "___ ___ ____",
                                            validator: (input) {
                                              if (input!.isEmpty) {
                                                return S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty;
                                              } else if (input.length < 2) {
                                                return 'Invalid Name';
                                              } else if (!input.contains(RegExp(
                                                  r'^[a-zA-Z0-9\s]+$'))) {
                                                return 'Invalid Name';
                                              } else {
                                                return null;
                                              }
                                            },
                                            textInputType: TextInputType.name,
                                          ),
                                          CustomDivider(
                                            dividerColor: Colors.grey.shade300,
                                            horizontalPadding: 0,
                                            verticalPadding: minHeight,
                                          ),
                                          // SizedBox(
                                          //   height: minHeight,
                                          // ),
                                        ],
                                      ),
                                      Wrap(
                                        children: [
                                          FormFieldStyle(
                                            controller: benAddressController,
                                            label: S
                                                .of(context)
                                                .beneficiary_address,
                                            hint: "___ ___ ____",
                                            validator: (input) {
                                              if (input!.isEmpty) {
                                                return S
                                                    .of(context)
                                                    .fieldShouldNotBeEmpty;
                                              } else if (input.length < 2) {
                                                return 'Invalid address';
                                              } /* else if (!input
                                          .contains(RegExp(r'^[a-zA-Z0-9\s]+$'))) {
                                        return 'Invalid Name';
                                      } */
                                              else {
                                                return null;
                                              }
                                            },
                                            textInputType: TextInputType.name,
                                          ),
                                          CustomDivider(
                                            dividerColor: Colors.grey.shade300,
                                            horizontalPadding: 0,
                                            verticalPadding: 8.0,
                                          ),
                                          // SizedBox(
                                          //   height: minHeight,
                                          // ),
                                        ],
                                      ),
                                      Remarks(
                                          remarksController: remarksController),
                                    ],
                                  ),
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Client Declaration:',
                                    style: textBodyBold,
                                  ),
                                  const SizedBox(height: 8), //textFaded
                                  Text(
                                    'I understand, acknowledge and declare that ‘Cash by Code’ service is a part of Mutual Trust Bank’s (MTB) digital banking solutions. The code generated by this service will allow an user to withdraw cash from MTB ATMs and I unconditionally take risk and responsibility relating to the confidentiality and usage of the code; the Bank is indemnified by me for any use and misuse including any consequences arising out of the usage of the code. I agree to avail the service following the below limits and complying the transaction profile, AML/CFT policy and guideline of the Bank as well as applicable laws of the land.',
                                    style: textSmall.copyWith(
                                        color: Colors.grey.shade600),
                                    textAlign: TextAlign.justify,
                                  ),
                                  const SizedBox(height: 16),
                                  const Text(
                                    'Important Info:',
                                    style: textBodyBold,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Per Code Amount : Tk. 500 – Tk. 20,000\nPer Day Count: Upto 5 Code per day\nCode Validity: 1 hour',
                                    style: textSmall.copyWith(
                                        color: Colors.grey.shade600),
                                    textAlign: TextAlign.justify,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          onPressed: cardProductNameStr.isNotEmpty &&
                                  selectedAmount.isNotEmpty
                              ? () async {
                                  //AppHelper.unfocus();

                                  generateOtp(context);
                                }
                              : null,
                          text: S.of(context).agree_next,
                          isDefault: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onCashByCodeCardTypeSelection(
      CardSummaryData data, String cardNum) async {
    // TODO: implement onCardTypeSelection
    selectedCardSummaryData = data;
    selectedCardNumber = await cardNum.decrypted();
    setState(() {
      cardProductNameStr = data.accountType!;
    });
  }

  Future<void> generateOtp(context) async {
    //purpose
    AppHelper.unfocus();

    if (benMobController.text.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, 'Receiver Mobile Number Required',
            isError: true);
      }
      return;
    }
    if (benMobController.text.length < 11) {
      if (context.mounted) {
        showCustomSnackBar(context, 'Not Valid Mobile Number', isError: true);
      }
      return;
    }

    if (benNameController.text.isEmpty) {
      if (context.mounted) {
        showCustomSnackBar(context, 'Receiver Name Required', isError: true);
      }
      return;
    }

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
        purpose: await OTPPurposeTypeIdConstants.cashByCodePurpose.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await OTPPurposeTypeIdConstants.cashByCodeOtpID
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
              name: 'Cash by Code for ',
              value: selectedCardSummaryData.maskedCard ?? ''),
        ];

        ref.read(progressProvider.notifier).state = 0.0;
        ref.read(progressValueProvider.notifier).state = 120;
        AppHelper.of(context)
            .showOTPInputDialog(this, transferData, userOtpRefCode);
      }
    } else {
      if (context.mounted) {
        showCustomSnackBar(
            context,
            (await response?.globalResponse?.executionMessage
                    .toString()
                    .decrypted()) ??
                "");
      }
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String otpValue, String refCode) {
    userOtpValue = otpValue;
    if (refCode.isNotEmpty) {
      userOtpRefCode = refCode;
    }
    cashByCodeRequestSubmit();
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

  void cashByCodeRequestSubmit() async {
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
        purpose: await OTPPurposeTypeIdConstants.cashByCodePurpose.encrypted());

    CashByCodeData inPullData = CashByCodeData(
        drAccountNo: selectedCardSummaryData.accountNumber,
        amount: await selectedAmount.encrypted(),
        benMobileNo: await benMobController.text.encrypted(),
        benName: await benNameController.text.encrypted(),
        benAddress: await benAddressController.text.encrypted(),
        oTPServiceVerification: otpData);

    final response = await ref
        .read(cashByCodeGenerateProvider(Tuple2(inPullData, otpData)).future);
/*
  late String mobileNumber;
  late String cardNumber;
  late String amount;
  late String cashByCodeGenerated;


        */

    if (response!.globalResponse!.isValid!) {
      if (response.data != null) {
        generatedCode = response.data!.code!;
        Navigator.of(context).pushNamed('/CashByCodeGeneratedScreen',
            arguments: Tuple4(
                benMobController.text,
                selectedCardSummaryData.maskedCard ?? "",
                selectedAmount,
                await generatedCode.decrypted()));
      }
      // final data = SuccessFailedDom(
      //     isSuccess: true,
      //     title: 'Cash by Code is Successful', //change the test
      //     message: '',
      //     buttonType: ButtonType.home);
      // Navigator.of(context).pushNamedAndRemoveUntil(
      //     '/CommonSuccessFailedScreen', (Route<dynamic> route) => false,
      //     arguments: data);
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, response.globalResponse!.executionMessage ?? '');
      }
    }

    AppHelper.hideLoader(loader);
  }

  @override
  void onCashByCodeAmountValueSelected(String value, int intPosition) {
    // TODO: implement onCashByCodeStringValueSelected
    setState(() {
      selectedAmount = value;
    });
  }

  @override
  void onContactSelection(String contactname, String contactNumber) {
    // TODO: implement onContactSelection
    // beneficiaryName = contactname;
    // beneficiaryMoblineNo = contactNumber;

    benMobController.text = contactNumber;
    benNameController.text = contactname;
  }
}
