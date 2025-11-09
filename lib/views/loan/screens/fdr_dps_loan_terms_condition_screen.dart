import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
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
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_request_dom.dart';
import 'package:mtb_smart_banking/views/loan/viewmodels/loan_fdr_dps_view_model.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';

// ignore: must_be_immutable
class FdrDpsTermConditionScreen extends ConsumerStatefulWidget {
  late LoanRequestData loanData;
  FdrDpsTermConditionScreen({super.key, required this.loanData});

  static const htmlTermsCondition =
      r"""<b>Mutual Trust Bank Limited (MTB)</b></br>Accounts shall be subject to the provisions of the laws of land and guidelines & instructions issued by the competent authorities. Unless there is anything repugnant in the subject or context, the Terms and Conditions of the link (current or savings) account shall also be applicable in this FD or Recurring/Saving Deposit Scheme account.</br></br>
        <b>General Instructions</b></br>1. While existing Customer(s) open(s) a new account the Bank shall replicate necessary information of the said customers from the previous/link account opening form(s).<br>
        2. Accounts will be transferred to unclaimed account status 10 years after maturity as per sec 35 of the Banking Companies Act, 1991.</br>
        3. Account(s) upon which attachment order(s) or other legal notice(s) prohibiting operation of the account(s) has/have been received from the competent authority will be ruled off and no further operation will be allowed till such time as the prohibiting order is removed.</br>
        4. Nominee of the FD or Recurring/Saving Deposit Scheme will be same as the respective link (current/savings) account. To change the nominee, please visit any of our branches.</br>
        5. Beneficiary name in FD or Recurring/Saving Deposit Scheme account shall be same as respective link account.</br></br>
        <b>Payment of Installment (Applicable for Recurring/Savings Deposit Schemes)</b></br> 1. The customer shall be responsible for maintaining adequate balance in his/her link account so that bank can realize the installments on the due date. In case the installment amount is not available on the due date, installment failure charge will be applicable as per schedule of charges.</br>
        2. If the customer fails to pay total 3 installments, SMS will be sent to customer’s mobile no. available with link account to notify the same. If the customer fails to pay the dues within 7 working days of receiving the SMS, then  Bank reserves the right to close the account.</br></br>
        <b><Bank Accounts & Interest</b></br> 1. The Bank may continue to rely upon the information provided in the account opening form until receipt of written change request from customer.</br>
        2. The amount payable at maturity/closure shall be subject to deduction of tax, excise duty etc. imposed by the Government from time to time.</br></br>
        <b>Loan Facility</b></br> Loan facility may be allowed against lien/pledge on such instrument at the Bank’s prescribed rates and rules.</br></br>
        <b>Lien</b></br>If this FD or Recurring/Saving Deposit Scheme is under lien by me for serving any loan, then the Bank shall be at liberty to encash this FD or Recurring/Saving Deposit Scheme at any time and adjust the loan if the loan liability is not adjusted on due time and/or renew the FD or Recurring/Saving Deposit Scheme without any further instruction from me till the expiry of the loan and thereafter encash this FD or Recurring/Saving Deposit Scheme and adjust the loan if the loan is not settled by me before expiry. </br></br>
        <b><Encashment, Renewal & Withdrawal></b></br> 1. Unless prior written notice is received by the Bank, on the due date the deposit will be automatically renewed at the discretion of the Bank without notice for the same period at the prevailing rate of interest. However, special savings/recurring deposit scheme will not fall under the purview of this.</br>
        2. In case of encashment or availing loan against fixed deposit, original instrument has to be submitted to the Bank, duly discharged by the Customer.</br>
        3. The Bank may, at its sole discretion, allow pre-mature encashment of fixed deposits and recurring/special deposit schemes. All such pre-mature encashment will be subject to levy or penalties, as the Bank may determine and these may be subject to change without notice.</br>
        4. In case of  pre-mature encashment, any additional amount already paid to the customer will be adjusted with the principal amount. </br></br>
        <b>Indemnity</b></br> I also agree to fully indemnify the Bank against all costs and expenses (including legal fees) arising in any way in connection with the above accounts, these terms and conditions or, in enforcing these terms and conditions and in recovering of any amount due to the Bank or incurred by the Bank in any legal proceeding of whatever nature.""";

  @override
  ConsumerState<FdrDpsTermConditionScreen> createState() =>
      _FdrDpsTermConditionScreenState();
}

class _FdrDpsTermConditionScreenState
    extends ConsumerState<FdrDpsTermConditionScreen>
    implements OTPInputWidgetCallback {
  final isAgreed = StateProvider((ref) => false);

  String appSignature = '';

  var userOtpValue = '';

  var userOtpRefCode = '';

  late OverlayEntry loader;

  @override
  Widget build(BuildContext context) {
    loader = AppHelper.overlayLoader(context);
    if (Platform.isAndroid) {
      getSignature();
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
            extendedAppbar(context, S.of(context).loan_againts_fdr_dps, false),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                        child: Text(
                      S.of(context).terms_conditions,
                      style: textBody.copyWith(
                          letterSpacing: 1.2,
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 20),
                    )),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(8),
                      child: Html(
                          data: FdrDpsTermConditionScreen.htmlTermsCondition),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Checkbox(
                          value: ref.watch(isAgreed),
                          activeColor: Theme.of(context)
                              .colorScheme
                              .primary, // Color when checked
                          checkColor: Colors.white,
                          onChanged: (value) {
                            ref.read(isAgreed.notifier).state = value!;
                          },
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              ref.read(isAgreed.notifier).state =
                                  !ref.read(isAgreed);
                            },
                            child: Text(
                              S.of(context).terms_condition_agree,
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  CustomButton(
                    onPressed: !ref.watch(isAgreed)
                        ? null
                        : () {
                            getOtpVerification();
                            //getLoanFdrDpsRequest(ref, context);
                          },
                    text: S.of(context).agree,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> getSignature() async {
    String signature = await AppHelper.appsSignatureCode();

    appSignature = signature;
  }

  Future<void> getOtpVerification() async {
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet);
      }
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    SendOTPData otpRequest = SendOTPData(
      purpose: await OTPPurposeTypeIdConstants.loanAgaintsFdrDps.encrypted(),
      oTPType: await AppHelper.getEncypted("1"),
      oTPId: await OTPPurposeTypeIdConstants.loanAgaintsFdrDpsId
          .toString()
          .encrypted(),
      isOTPForCardMobile: false,
      isResent: false,
      appsReferenceCode: await appSignature.encrypted(),
      oTPReferenceCode: await "".encrypted(),
    );
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [];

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

  //? Final API calling for create loan request
  void getLoanFdrDpsRequest() async {
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    AppHelper.showLoader(context, loader);
    OTPServiceVerification otpData = OTPServiceVerification(
        oTPGenerationReferenceCode: userOtpRefCode,
        userOTPValue: await userOtpValue.encrypted(),
        purpose: await OTPPurposeTypeIdConstants.loanAgaintsFdrDps.encrypted());
    widget.loanData.otpServiceVerification = otpData;
    final loanResponse =
        await ref.read(getLoanAgaintsFdrDps(widget.loanData).future);
    AppHelper.hideLoader(loader);
    if (loanResponse.globalResponse!.isValid!) {
      if (context.mounted) {
        Navigator.of(context).pushNamed('/LoanFdrDpsSuccessScreen',
            arguments: loanResponse.data);
      }
    } else {
      if (context.mounted) {
        AppHelper.showSnackbar(
            context, loanResponse.globalResponse!.executionMessage!);
      }
    }
  }

  @override
  void onCancelOTP() {}

  @override
  void onSubmitOTP(String value, String refCode) {
    userOtpValue = value;
    // userOtpRefCode = refCode;
    getLoanFdrDpsRequest();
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
      callback.resendAction();
    }

    if (response?.data != null) {
      // otpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }
}
