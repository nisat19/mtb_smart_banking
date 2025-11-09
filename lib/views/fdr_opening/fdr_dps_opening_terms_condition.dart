import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/dps_selection_widget.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_account_productInfo_v2_req_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/deposit_cration_request_response.dart';
import 'package:mtb_smart_banking/views/fdr_opening/model/link_account_req_response.dart';
import 'package:mtb_smart_banking/views/otp_input/otp_input_widgets.dart';
import 'package:mtb_smart_banking/views/school_fees/model/send_otp_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/view_model/OwnAccountCardTransferViewModel.dart';

String htmlTermsCondition = "";

// ignore: must_be_immutable
class FdrDpsOpeningTermCondition extends ConsumerStatefulWidget {
  final FdrCreationInfo depositCreationInfo;
  /*late Tuple7<AccountInfoModel, String, String, int, AccInfoList,
      ProductInfoModel, FdrCreationInfo> selectedDepositDetailsData; */
  const FdrDpsOpeningTermCondition(
      {super.key, required this.depositCreationInfo});

  @override
  ConsumerState<FdrDpsOpeningTermCondition> createState() =>
      _FdrDpsOpeningTermConditionState();
}

class _FdrDpsOpeningTermConditionState
    extends ConsumerState<FdrDpsOpeningTermCondition>
    implements OTPInputWidgetCallback {
  final isAgreed = StateProvider((ref) => false);

  String appSignature = '';
  var userOtpValue = '';
  var userOtpRefCode = '';
  late OverlayEntry loader;

  late AccountInfoModel accInfoObj;
  late String fdrOrDpsAmount;
  late String depositType; //dps, fdr
  late String depositBankingTypeStr; //cbs, icbs
  late int tenor;
  late AccInfoList accInfoList;
  late ProductInfoModel productInfoObj;
  late FdrCreationInfo fdrCreationInfo;

  @override
  Widget build(BuildContext context) {
    /* accInfoObj = widget.selectedDepositDetailsData.item1;
    fdrOrDpsAmount = widget.selectedDepositDetailsData.item2;
    depositType = widget.selectedDepositDetailsData.item3;
    tenor = widget.selectedDepositDetailsData.item4;
    accInfoList = widget.selectedDepositDetailsData.item5;
    productInfoObj = widget.selectedDepositDetailsData.item6;
    fdrCreationInfo = widget.selectedDepositDetailsData.item7; */

    /*
      AccountInfoModel? accountInfoModel;
  String? totalDepositOpeningAmount;
  String? depositBankingTypeStr;
  int? depositTenor;
  AccInfoList? accInfoListObj;
  ProductInfoModel productInfoModelObj;
  //last 4 parameters for FDR only
  String? tenureType;
  String? paymentMethod;
  String? transferAccount;
  List<AccountNomineeInfoModel>? accNomineeInfoList;

    */

    depositType = widget.depositCreationInfo.depositCreationTypeStr;
    accInfoObj = widget.depositCreationInfo.accountInfoModel;
    fdrOrDpsAmount = widget.depositCreationInfo.totalDepositOpeningAmount;
    depositBankingTypeStr = widget.depositCreationInfo.depositBankingTypeStr;
    tenor = widget.depositCreationInfo.depositTenor;
    accInfoList = widget.depositCreationInfo.accInfoListObj;
    productInfoObj = widget.depositCreationInfo.productInfoModelObj;

    if (depositType == 'DPS') {
      if ((ref.read(depositBankingType)) == "ICBS") {
        htmlTermsCondition =
            "<b>Mutual Trust Bank PLC</b><br/> <br/> Accounts shall be subject to the provisions of the laws of land and guidelines &amp; instructions issued by the competent authorities. Unless there is anything repugnant in the subject or context, the Terms and Conditions of the link (current or savings) account shall also be applicable in this DPS/Recurring/Savings Deposit Scheme account. <br/> <b><br/> General Instructions<br/></b> <br/> 1. While existing Customer(s) open(s) a new account, the Bank shall replicate necessary information of the said customers from the previous/link account opening form(s).<br/> 2. Accounts will be transferred to unclaimed account status 10 years after maturity as per sec 35 of the Banking Companies Act, 1991.<br/> 3. Account(s) upon which attachment order(s) or other legal notice(s) prohibiting operation of the account(s) has/have been received from the competent authority will be ruled off and no further operation will be allowed till such time as the prohibiting order is removed.<br/> 4. Nominee of the DPS/Recurring/Saving Deposit Scheme will be same as the respective link (current/ savings) account. To change the nominee, please visit the branch where your link account was opened.<br/> 5. Beneficiary name in DPS/Recurring/Savings Deposit Scheme account shall be same as respective link account.<br/> <b><br/> Sharia Instructions<br/></b> <br/> 1. This account will be operated based on &lsquo;Mudarabah&rsquo; principle.<br/> 2. Profit will be calculated based on daily balance and will be credited twice a year, in June and December. <br/> 3. The depositor shall carefully preserve the DPS/Saving Deposit Scheme receipt. In case the receipt is lost or damaged, the depositor must immediately inform the bank for taking necessary steps. A duplicate receipt may be issued subject to compliance with the bank's existing rules and procedures. If the depositor fails to inform the bank in time about the loss or damage of the receipt and if the deposit is fraudulently withdrawn, the bank shall not be liable.<br/> 4. The applicable Income Sharing Ratio (ISR) for this account will be same as the ISR approved by MTB ALCO. <br/> 5. The agreed Income Sharing Ratio (ISR) remains fixed for the duration of an existing scheme and cannot be modified by the bank. Any changes to the ISR will only apply to newly opened and renewed schemes.<br/> 6. Distributable Investment Income refers to the income remaining after deducting a specified proportion of the investment income for the 'Mudarabah Depositors' Profit Equalization Provision'. The amount of this provision shall be determined by the bank from time to time.<br/> 7. To enable automatic monthly installment deductions, customers must maintain a separate Mudarabah savings linked account at the bank. Direct installment deposits are not allowed. Instead, regular deductions will be made from the savings account based on the customer's standing instructions.<br/> 8. Upon maturity, the total deposit amount, including accrued profit, will be transferred to the depositor's linked account.<br/> 9. Generally, premature encashment of DPS/ Saving Deposit Schemes is not permitted. However, if a customer needs to withdraw their deposit prematurely due to unavoidable circumstances, the predetermined Income Sharing Ratio (ISR) may be reduced. In such cases, the profit will be paid according to the prevailing &lsquo;premature encashment policy'.<br/> 10. Additionally, other terms and conditions of the Mudarabah contract as outlined in Islamic Shariah will be applicable where relevant.<br/> <br/> <br/> <b><br/> Payment of Installment (Applicable for Recurring/ Savings Deposit Schemes)<br/></b> <br/> 1. The customer shall be responsible for maintaining adequate balance in his/her link account so that bank can realize the installments on the due date. In case the installment amount is not available on the due date, installment failure charge may be applicable as per schedule of charges. Consequently, the ultimate maturity amount may also differ from the tentative one. <br/> <br/> <br/> <br/><b> Bank Accounts &amp; Profit</b><br/> <br/> <br/> 1. The Bank may continue to rely upon the information provided in the account opening form until receipt of written change request from customer.<br/> <br/> 2. The amount payable at maturity/closure shall be subject to deduction of tax, excise duty etc. imposed by the Government from time to time.<br/> <br/> <br/><b> Encashment, Renewal &amp; Withdrawal<br/></b> <br/> 1. Unless prior written notice is received by the Bank, on the due date, the deposit will be automatically renewed at the discretion of the Bank without notice for the same period at the prevailing Income Sharing Ratio (ISR). <br/> <br/> 2. In case of encashment, original instrument has to be submitted to the Bank, duly discharged by the Customer.<br/> <br/> 3. The Bank may, at its sole discretion, allow premature encashment of recurring deposit schemes. All such pre-mature encashment may become subject to levy or penalties, as the Bank may determine and these may be subject to change without notice.<br/> <br/> 4. In case of premature encashment, any additional amount already paid to the customer will be accordingly adjusted with the principal amount.<br/>";
      } else {
        htmlTermsCondition =
            "<b>Mutual Trust Bank PLC</b> <br/>Accounts shall be subject to the provisions of the laws of land and guidelines <![CDATA[&]]> instructions issued by the competent authorities. Unless there is anything repugnant in the subject or context, the Terms and Conditions of the link (current or savings) account shall also be applicable in this FD or Recurring/Saving Deposit Scheme account.<br/><br/> <b>General Instructions</b><br/> 1. While existing Customer(s) open(s) a new account the Bank shall replicate necessary information of the said customers from the previous/link account opening form(s).<br/> 2. Accounts will be transferred to unclaimed account status 10 years after maturity as per sec 35 of the Banking Companies Act, 1991.<br/> 3. Account(s) upon which attachment order(s) or other legal notice(s) prohibiting operation of the account(s) has/have been received from the competent authority will be ruled off and no further operation will be allowed till such time as the prohibiting order is removed.<br/> 4. Nominee of the FD or Recurring/Saving Deposit Scheme will be same as the respective link (current/savings) account. To change the nominee, please visit any of our branches.<br/> 5. Beneficiary name in FD or Recurring/Saving Deposit Scheme account shall be same as respective link account.<br/><br/> <b>Payment of Installment (Applicable for Recurring/Savings Deposit Schemes)</b><br/> 1. The customer shall be responsible for maintaining adequate balance in his/her link account so that bank can realize the installments on the due date. In case the installment amount is not available on the due date, installment failure charge will be applicable as per schedule of charges.<br/> 2. If the customer fails to pay total 3 installments, SMS will be sent to customer’s mobile no. available with link account to notify the same. If the customer fails to pay the dues within 7 working days of receiving the SMS, then Bank reserves the right to close the account.<br/><br/> <b><![CDATA[Bank Accounts & Interest]]></b><br/> 1. The Bank may continue to rely upon the information provided in the account opening form until receipt of written change request from customer.<br/> 2. The amount payable at maturity/closure shall be subject to deduction of tax, excise duty etc. imposed by the Government from time to time.<br/><br/> <b>Loan Facility</b><br/> Loan facility may be allowed against lien/pledge on such instrument at the Bank’s prescribed rates and rules.<br/><br/> <b>Lien</b><br/> If this FD or Recurring/Saving Deposit Scheme is under lien by me for serving any loan, then the Bank shall be at liberty to encash this FD or Recurring/Saving Deposit Scheme at any time and adjust the loan if the loan liability is not adjusted on due time and/or renew the FD or Recurring/Saving Deposit Scheme without any further instruction from me till the expiry of the loan and thereafter encash this FD or Recurring/Saving Deposit Scheme and adjust the loan if the loan is not settled by me before expiry. <br/><br/> <b><![CDATA[Encashment, Renewal & Withdrawal]]></b><br/> 1. Unless prior written notice is received by the Bank, on the due date the deposit will be automatically renewed at the discretion of the Bank without notice for the same period at the prevailing rate of interest. However, special savings/recurring deposit scheme will not fall under the purview of this.<br/> 2. In case of encashment or availing loan against fixed deposit, original instrument has to be submitted to the Bank, duly discharged by the Customer.<br/> 3. The Bank may, at its sole discretion, allow pre-mature encashment of fixed deposits and recurring/special deposit schemes. All such pre-mature encashment will be subject to levy or penalties, as the Bank may determine and these may be subject to change without notice.<br/> 4. In case of pre-mature encashment, any additional amount already paid to the customer will be adjusted with the principal amount. <br/><br/> <b>Indemnity</b><br/> I also agree to fully indemnify the Bank against all costs and expenses (including legal fees) arising in any way in connection with the above accounts, these terms and conditions or, in enforcing these terms and conditions and in recovering of any amount due to the Bank or incurred by the Bank in any legal proceeding of whatever nature.";
      }
    } else {
      depositType = 'FDR';
      if ((ref.read(depositBankingType)) == "ICBS") {
        htmlTermsCondition =
            "<b>Mutual Trust Bank PLC</b><br/> <br/>Accounts shall be subject to the provisions of the laws of land and guidelines &amp; instructions issued by the competent authorities. Unless there is anything repugnant in the subject or context, the Terms and Conditions of the link (current or savings) account shall also be applicable in this Term Deposit account.<br/><br/>General Instructions<br/><br/>1. While existing Customer(s) open(s) a new account, the Bank shall replicate necessary information of the said customers from the previous/link account opening form(s).<br/><br/>2. Accounts will be transferred to unclaimed account status 10 years after maturity as per sec 35 of the Banking Companies Act, 1991.<br/><br/>3. Account(s) upon which attachment order(s) or other legal notice(s) prohibiting operation of the account(s) has/have been received from the competent authority will be ruled off and no further operation will be allowed till such time as the prohibiting order is removed.<br/><br/>4. Nominee of the Term Deposit (TD) account will be same as the respective link (current/ savings) account. To change the nominee, please visit the branch where your link account was opened.<br/><br/>5. Beneficiary name in Term Deposit (TD) account shall be same as respective link account.<br/><br/>Sharia Instructions<br/><br/>1. This account will be operated based on &lsquo;Mudarabah&rsquo; principle.<br/><br/> 2. Profit will be calculated based on daily balance and will be credited upon maturity.<br/><br/> 3. The depositor shall carefully preserve the Term Deposit Advice Receipt. In case the receipt is lost or damaged, the depositor must immediately inform the bank for taking necessary steps. A duplicate receipt may be issued subject to compliance with the bank's existing rules and procedures. If the depositor fails to inform the bank in time about the loss or damage of the receipt and if the deposit is fraudulently withdrawn, the bank shall not be held liable.<br/> <br/>4. The applicable Income Sharing Ratio (ISR) for this account will be same as the ISR approved by MTB ALCO.<br/><br/>5. The agreed Income Sharing Ratio (ISR) remains fixed for the initial tenure of an existing term deposit account and cannot be modified by the bank. Any changes to the ISR will only apply to newly opened and renewed accounts.<br/><br/> 6. Distributable Investment Income refers to the income remaining after deducting a specified proportion of the investment income for the 'Mudarabah Depositors' Profit Equalization Provision'. The amount of this provision shall be determined by the bank from time to time.<br/><br/> 7. To enable necessary deductions, customers must maintain a separate Mudarabah savings/current linked account at the bank.<br/> <br/>8. Upon maturity, the total or partial balance of the TD account will be either transferred to the depositor's linked account or renewed for another term, in accordance with the customer's instructions.<br/><br/>9. Generally, premature encashment of Term Deposit accounts is not permitted. However, if a customer needs to withdraw their deposit prematurely due to unavoidable circumstances, the predetermined<br/><br/> Income Sharing Ratio (ISR) may be reduced. In such cases, the profit will be paid according to the prevailing &lsquo;premature encashment policy'.<br/><br/> 10. Additionally, other terms and conditions of the Mudarabah contract as outlined in Islamic Shariah will be applicable where relevant.<br/> <br/>Bank Accounts &amp; Profit<br/> <br/>1. The Bank may continue to rely upon the information provided in the account opening form until receipt of written change request from customer.<br/> <br/>2. The amount payable at maturity/closure shall be subject to deduction of tax, excise duty etc. imposed by the Government from time to time.<br/> <br/>Withdrawal Facility<br/><br/>In compliance with the Bank&rsquo;s prescribed procedures, withdrawal facility may be allowed against this Term Deposit account.<br/><br/><br/><br/>Lien<br/><br/>If this Term Deposit account is under lien by me for serving any financing facility, then the Bank shall be at liberty to encash this TD at any time and adjust the facility if the liability is not adjusted on due time and/or renew the TD without any further instruction from me till the expiry of the facility and thereafter encash this TD and adjust the liability if the facility is not settled by me before expiry.<br/> <br/>Encashment, Renewal &amp; Withdrawal<br/><br/>1. Unless prior written notice is received by the Bank, on the due date, the deposit will be automatically renewed at the discretion of the Bank without notice for the same period at the prevailing Income Sharing Ratio (ISR).<br/> <br/>2. In case of encashment or availing &lsquo;Withdrawal Facility&rsquo; against any Term Deposit account, original instrument has to be submitted to the Bank, duly discharged by the Customer.<br/><br/>3. The Bank may, at its sole discretion, allow premature encashment of Term Deposit accounts. All such pre-mature encashment may become subject to levy or penalties, as the Bank may determine and these may be subject to change without notice.<br/> <br/>4. In case of premature encashment, any additional amount already paid to the customer will be accordingly adjusted with the principal amount.<br/> <br/>Indemnity<br/><br/>I also agree to fully indemnify the Bank against all costs and expenses (including legal fees) arising in any way in connection with the above accounts, these terms and conditions or, in enforcing these terms and conditions and in recovering of any amount due to the Bank or incurred by the Bank in any legal proceeding of whatever nature.";
      } else {
        htmlTermsCondition =
            "<b>Mutual Trust Bank PLC</b> <br/> Accounts shall be subject to the provisions of the laws of land and guidelines &amp; instructions issued by the competent authorities. Unless there is anything repugnant in the subject or context, the Terms and Conditions of the link (current or savings) account shall also be applicable in this FD or Recurring/Saving Deposit Scheme account. <br/> <br/> General Instructions<br/> 1. While existing Customer(s) open(s) a new account the Bank shall replicate necessary information of the said customers from the previous/link account opening form(s).<br/> 2. Accounts will be transferred to unclaimed account status 10 years after maturity as per sec 35 of the Banking Companies Act, 1991.<br/> 3. Account(s) upon which attachment order(s) or other legal notice(s) prohibiting operation of the account(s) has/have been received from the competent authority will be ruled off and no further operation will be allowed till such time as the prohibiting order is removed.<br/> 4. Nominee of the FD or Recurring/Saving Deposit Scheme will be same as the respective link (current/savings) account. To change the nominee, please visit any of our branches.<br/> 5. Beneficiary name in FD or Recurring/Saving Deposit Scheme account shall be same as respective link account. <br/> <br/> Payment of Installment (Applicable for Recurring/Savings Deposit Schemes)<br/> 1. The Bank shall not be responsible for informing the depositor(s) to maintain adequate balance in his/her/their link account(s) to pay the installments.<br/> 2. The maturity amount mentioned on the recurring deposit/scheme advice is subject to payment of all installments on time.<br/> 3. The Bank reserves the right to close any recurring deposit scheme account for non-payment of total three installments.<br/> <br/> Bank Accounts &amp; Interest<br/> 1. The Bank may continue to rely upon the information provided in the account opening form until it is notified to the contrary by any one and, if it deems necessary, has been able to advise everyone whom it considers to be affected by it.<br/> 2. The amount payable at maturity/closure shall be paid subject to the deduction of tax, excise duty etc. imposed by the Government from time to time.<br/> <br/> Loan Facility<br/> Loan facility may be allowed against lien/pledge on such instrument at the Bank&rsquo;s prescribed rates and rules.<br/> <br/> Lien<br/> If this FD or Recurring/Saving Deposit Scheme is under lien by me for serving any loan, then the Bank shall be at liberty to encash this FD or Recurring/Saving Deposit Scheme at any time and adjust the loan if the loan liability is not adjusted on due time and/or renew the FD or Recurring/Saving Deposit Scheme without any further instruction from me/us till the expiry of the loan and thereafter encash this FD or Recurring/Saving Deposit Scheme and adjust the loan if the loan is not settled by me/us before expiry. <br/> <br/> Encashment, Renewal &amp; Withdrawal<br/> 1. Unless prior written notice is received by the Bank, on the due date the deposit will be automatically renewed at the discretion of the Bank without notice for the same period at the prevailing rate of interest. However, special savings/recurring deposit scheme will not fall under the purview of this. <br/> 2. The Bank may, at its sole discretion, allow pre-mature withdrawal of fixed deposits and recurring/special deposit schemes. All such pre-mature withdrawals will be subject to levy or penalties and charges, as the Bank may determine and these may be subject to change without notice. <br/> 3. In case of early encashment, any additional amount already paid to the customer will be adjusted with the principal amount<br/> <br/> Disruption due to network Failure / Security breaches<br/> 1. If the customer request is failed due to any network failure, bank will not be liable for such failure<br/> 2. Bank will not be liable for any security breach of customer&rsquo;s device and it subsequent consequences <br/> <br/> <br/> <br/> Indemnity<br/> I also agree to fully indemnify the Bank against all costs and expenses (including legal fees) arising in any way in connection with the above accounts, these terms and conditions or, in enforcing these terms and conditions and in recovering of any amount due to the Bank or incurred by the Bank in any legal proceeding of whatever nature.<br/>";
      }
    }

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
            extendedAppbar(context, '$depositType Opening', false),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                        child: Text(
                      S.of(context).terms_conditions,
                      style: textLarge.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold),
                    )),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.grey,
                              width: 1.0), // Customize border color and width
                          borderRadius: BorderRadius.circular(
                              8), // Optional: round the corners
                        ),
                        // child: SingleChildScrollView(
                        //   padding: const EdgeInsets.all(8),
                        //   child: Html(data: htmlTermsCondition),
                        // ),
                        child: SingleChildScrollView(
                            child: Html(style: {
                          'html': Style(
                            textAlign: TextAlign.justify,
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary,
                          ),
                        }, data: htmlTermsCondition)),
                      ),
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
                            child: Text(S.of(context).terms_condition_agree,
                                style: textSmall),
                          ),
                        )
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: S.of(context).back_arrow,
                          isDefault: false,
                          color: Theme.of(context).colorScheme.secondary,
                          onPressed: () {
                            // ref.read(selectedAccountNoText.notifier).state = '';
                            // selectedAccountAvailableBalance = '';
                            // ref.read(selectedFdAccountInfoPositionInt.notifier).state =
                            //     -1;
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                      Expanded(
                        child: CustomButton(
                          isDefault: true,
                          onPressed: !ref.watch(isAgreed)
                              ? null
                              : () {
                                  Navigator.of(context).pushNamed(
                                      '/FdrAccountDetails',
                                      arguments: widget.depositCreationInfo);

                                  //getOtpVerification();
                                  /*if (depositType == 'FDR') {
                                    //submitForm();
                                    Navigator.of(context).pushNamed(
                                        '/FdrAccountDetails',
                                        arguments: widget.depositCreationInfo);
                                  } else {
                                    Navigator.of(context).pushNamed(
                                        '/FdrAccountDetails',
                                        arguments: widget.depositCreationInfo);
                                  } */
                                },
                          text: S.of(context).next_arrow,
                        ),
                      ),
                    ],
                  )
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

  Future<void> submitForm() async {
    if (ref.read(isAgreed) == false) {
      showCustomSnackBar(
          context, "You need to agree or accept nominne information.",
          isWarning: true);
      return;
    }

    if (!await ConnectionStatusSingleton.getInstance().checkConnection() &&
        context.mounted) {
      showCustomSnackBar(context, S.of(context).no_internet, isError: true);
      return;
    }

    if (context.mounted) AppHelper.showLoader(context, loader);

    // Printing the returned values

    SendOTPData otpRequest = SendOTPData(
        purpose: await "Deposit Creation"
            .encrypted(), //await purposeString.encrypted(),
        oTPType: await AppHelper.getEncypted("1"),
        oTPId: await "79".encrypted(), //purposeInt.toString().encrypted(),
        isOTPForCardMobile: false,
        isResent: false,
        appsReferenceCode: await appSignature.encrypted(),
        oTPReferenceCode: await "".encrypted(),
        preTxn: SendOTPPreTxn(
            drAccountNo: await accInfoObj.accountNo!.encrypted(),
            drAccountType: await ''.encrypted(),
            crAccountNo: await ''.encrypted(),
            amount: await fdrOrDpsAmount.encrypted(),
            txnType: await depositType.encrypted()));
    SendOTPRes? response =
        await ref.read(transferOTPProvider(otpRequest).future);
    AppHelper.hideLoader(loader);
    ref.read(otpDataStateProvider.notifier).state = otpRequest;
    if (response != null && response.globalResponse!.isValid!) {
      userOtpRefCode = response.data?.oTPReferenceCode ?? '';
      if (context.mounted) {
        List<NameValuePairModel> transferData = [
          NameValuePairModel(
              name: 'Linked Account', value: accInfoObj.accountNo!),
          NameValuePairModel(
              name: '$depositType Opening Amount',
              value:
                  'BDT ${double.parse(fdrOrDpsAmount).formatWithCommasAndTwoDecimals()}'),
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
      print('Resend Timer Start initiated');
      if (response!.globalResponse!.isValid!) {
        callback.resendAction();
      }
    }

    if (response?.data != null) {
      userOtpRefCode = response?.data?.oTPReferenceCode ?? '';
    }
  }
}


/*

 if (depositType == 'FDR') {
                            //submitForm();
                            Navigator.of(context).pushNamed(
                                '/FdrAccountDetails',
                                arguments: Tuple6(
                                    accInfoObj,
                                    fdrOrDpsAmount.toString(),
                                    depositType,
                                    tenor,
                                    accInfoList,
                                    productInfoObj));
                          } else {
                            Navigator.of(context).pushNamed(
                                '/FdrAccountDetails',
                                arguments: Tuple6(
                                    accInfoObj,
                                    fdrOrDpsAmount.toString(),
                                    depositType,
                                    tenor,
                                    accInfoList,
                                    productInfoObj));
                          }


*/
