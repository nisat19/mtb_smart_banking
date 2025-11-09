import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class TermsConditions extends ConsumerStatefulWidget {
  const TermsConditions({
    super.key,
  });

  @override
  ConsumerState<TermsConditions> createState() => _TermsConditionsState();
}

class _TermsConditionsState extends ConsumerState<TermsConditions> {
  int step = 9;
  bool isAgree = false;
  static const htmlTermsCondition =
      r"""<p style="text-align:justify"><strong>Account Service:</strong></p><p style="text-align:justify">Dear Sir,</p><p style="text-align:justify">I request you to open the MTB account in my name on the terms and Conditions set out below.</p><p style="text-align:justify">In consideration of Mutual Trust Bank PLC ("the Bank") opening and/or continuing any MTB account and providing banking services and facilities to me, I (&ldquo;the Customer&rdquo;) agree to be bound by the following terms and conditions. These terms and conditions shall apply to each and every account of whatever nature hereafter, opened or continued in the same name(s) by the Bank.</p><p style="text-align:justify">If I use the platform in a manner inconsistent with these Terms &amp; Conditions, MTB may block or suspend my account and/or take any other necessary steps it deems fit and as the circumstances require.</p><p style="text-align:justify">I have read and accepted the following Terms and Conditions carefully before submitting the account opening application.</p><ol style="text-align:justify"><li>I will be solely responsible for the activities done through this platform and it will be considered that I am using this platform through assisted mode.</li><li>The opening, operation and maintenance of the account shall be performed complying with the respective Bangladesh Financial Intelligence Unit (BFIU), Bangladesh Bank circular(s)/circular letter(s) and Bank's prevailing Risk Management Guideline.</li><li>I shall furnish all necessary document or documents as may be required and instructed by the Bank from time to time, failing which the Bank shall have the right to refuse opening/maintaining the account and/or provide the facilities, close the accounts and terminate and/or suspend the Services and claim necessary fees and charges in relation thereto. I shall always keep the Bank duly and immediately informed of any changes in my address, contact details, Designated Mobile Number and /or any other information as provided in the AOF or in such other documents provided subsequently related to the Account and Services failing which the Bank reserves the right to block my account in case of bouncing back of any mail or email containing any communications from the Bank&rsquo;s end to my designated address due to the address being improper/ invalid/ not updated</li><li>I agree that the use of the facilities and other banking services will constitute my agreement and acceptance of the applicable terms and conditions as well as my acknowledgement of the inherent risks in conducting any transaction and using the facilities and I authorize the Bank to follow/act on my instructions (as applicable) over telephone/mobile/internet and/or other means set out herein</li><li>The Bank reserves the absolute right at its discretion from time to time to modify, restrict, withdraw, cancel, suspend or discontinue the facilities and other banking services without giving any reason or prior notice.</li><li>The Customer(s) hereby authorize(s) the Bank to verify the genuineness of the Customer's NID.</li><li>The Bank reserves the right to accept or reject the application without notifying the customer.</li><li>In case of existing customer(s), all information specific to the individual submitted through this platform will replace the information provided earlier under the same fields to establish and/or maintain relationship with MTB.</li><li>The User also acknowledges to avoid the following activities while using the platform:<ol style="list-style-type:lower-roman"><li>Uploading any fake document</li><li>Taking/ uploading fake or indecent photograph</li><li>Providing misleading or false information</li></ol></li><li>The mobile number that I have provided for account opening is active and in my possession as bank may request information for verification purpose by contacting me over the mobile phone.</li><li>My voice and conversation with MTB over the mobile phone may be recorded for future reference.</li><li>By using the platform, I represent and warrant that:<ol style="list-style-type:lower-roman"><li>All the information provided by me is true and accurate.</li><li>I will use the platform only for the purpose for which it is intended to be used;</li><li>I will not try to harm the service and/or the platform in any way whatsoever</li></ol></li><li>The service and the platform may be subject to limitations, delays, and other problems inherent in the use of the internet including the Device used by me. MTB is not responsible for any delays, delivery failures, damages or losses resulting from such problems.</li><li>I agree that MTB may use my personal data to identify me. For the purposes of this Agreement, &ldquo;personal data&rdquo; means information about me and any documents from which I am identifiable, which I have provided to MTB.</li><li>I understand that MTB will maintain strict confidentiality of my information provided to MTB. I acknowledge that MTB shall have the right to monitor my account usage, and may disclose personal information to any of the following:<ol style="list-style-type:lower-roman"><li>Any regulatory, supervisory or government authority having jurisdiction over MTB</li><li>Any organization, service provider or financial institution for the purposes of carrying out permissible functions and activities of MTB</li><li>Any person/Entity to whom MTB is required or authorized by law or a court of law to disclose such information</li></ol></li><li>it may conflict with privacy act.</li><li>I agree that I shall defend, indemnify and hold MTB harmless from and against any and all claims, costs, damage, losses, liabilities and expenses arising out of or in connection with my violation or breach of any of the Terms and Conditions or any applicable law or regulation, whether or not referenced herein, or my use or misuse of the platform.</li><li>In case of signature mismatch between NID and uploaded signature, Bank may open the account on receipt of declaration from me regarding use of different signature for account opening.</li><li>I understand, Bank will use its prescribed phone number to send transaction/financial information related to my account(s).</li><li>I will be solely responsible to ensure the possession of the mobile phone/connection assigned to SMS Banking Service to maintain the confidentiality of financial information. If the mobile phone/connection is lost, stolen or sold to another individual, I shall immediately notify the Bank of the incident and cancel the service</li><li>I hereby agree that the Bank shall not be responsible for any disruption in SMS Banking Service due to any technical failure on the part of the Bank/mobile phone operator. The service shall remain effective until otherwise advised in writing by me.</li><li>The Bank reserves the right to close any account at its own discretion and without assigning any reason</li><li>Fees and charges will be as per Bank's schedule of charges. The Bank shall always be entitled without notice to me to levy or impose all customary banking and other charges and expenses in respect of any of the above account(s) or in respect of any other banking facilities provided to me by the Bank and to debit the relevant account(s) in accordance with the Bank's normal banking procedures. 24. Any Current/Savings account will be considered as &lsquo;Inoperative Account&rsquo; if there is no customer initiated transaction or no acknowledgement of receiving statement/ request for statement by customer in last 6 months.</li><li>Such &ldquo;Inoperative Account&rdquo; will be considered as &ldquo;Dormant&rdquo; after specific tenure as per the following-<ol><li> Savings Account: Minimum 18 months</li></ol></li><li>I agree that the account would be treated as a 'Dormant' Account &amp; will be blocked for any Debit transaction for Account safety by the Bank. I agree that the account status would change to 'Active' only on my (all joint holders) written instruction in this regard by me at any MTB branch. I understand that until the account status is 'Dormant', transactions through Banking Channels like ATM, POS, Internet Banking, Mobile App, etc. may not be allowed by the Bank</li><li>I understand that (As per Clause 35 of Banking Company Act 1991) Accounts will be transferred to Unclaimed account status after 10 (ten) years if there has been no transaction in the said account by the customer</li><li>I understand that any funds received by the Bank on my behalf are to be credited to the relevant accounts unless the Bank receives written instructions from me to the contrary</li><li>The Customer shall be solely responsible for ensuring the accuracy and completeness of Customer instructions. The Bank shall not be responsible for the consequences of any Customer instructions being incomplete, garbled or inaccurate</li><li>The Bank shall have the right to reverse or recover any amounts transferred through erroneous transactions in any of the accounts, from such accounts, without prior notice/intimation to the Customer. The Customer shall refund the amount credited erroneously in their account to the bank, if withdrawn</li><li>The Bank reserves the right to close any account having zero balance without transaction for three consecutive years</li><li>When an account is closed either by the constituents or by the Bank, the account holder is required to return all the unused cheque leaves and cards, if any, to the Bank. Charges as per the Bank's prevailing schedule will be recovered from account holder, who opts to close an account&nbsp;</li></ol><p style="text-align:justify">&nbsp;</p><p style="text-align:justify"><strong>Nominee:</strong></p><ol style="text-align:justify"><li>I shall appoint nominee(s) as per section 103 of the Bank Companies Act, 1991 (as amended up to date)</li><li>The account holder, with written instruction, may change the nominee(s) any time</li><li>In the event of my death, my nominee(s) will not be allowed to continue the account(s) and the amount deposited shall be paid to the nominee(s)/competent guardian in case of minor nominee after proper identification and upon obtaining such document(s) as the Bank may require</li><li>In case where there is/are no nominee(s), Succession Certificate from the appropriate court will be required for releasing amount after my demise.</li></ol><p style="text-align:justify">&nbsp;</p><p style="text-align:justify"><strong>Special Notes:</strong>&nbsp;</p><p style="text-align:justify">I am aware that I will be on-boarded through this platform and will be allowed to keep the account opening balance Tk 10. However, there is no bar on transaction limit and number of debit transaction is restricted to 10 to get interest for the month.</p><p style="text-align:justify">First cheque book is free and 2nd cheque book onward charge applicable as per bank policy.</p><p style="text-align:justify">SMS Fee is free and no debit card is allowed.</p><p style="text-align:justify">&nbsp;</p><p style="text-align:justify"><strong>Loan Service:</strong></p><ol style="text-align:justify"><li>MTB reserves full rights to grant or reject the loan as per its lending policy. The rate of any interest payable on any account may be displayed by the Bank at its various branches in Bangladesh or the bank&rsquo;s official website and further, I accept that this may be subject to change without sending notice to me, interest on any account will accrue in arrears from day to day in or, as otherwise determined by the Bank (in its absolute discretion), and be credited by the Bank to the relevant account(s)</li><li>Submission of loan application through this platform does not provide guarantee of final approval of loan. All other factors will be considered to allow the final approval</li><li>Loan installments will be collected from the Link Account</li><li>Before adjusting any principal amount, the following charges (if applicable) will be adjusted first: a. Government charges (eg: Tax, Excise duty) b. Bank charges c. Penal interest d. Regular interest</li><li>This Loan Agreement shall be governed by the laws in force in Bangladesh.</li><li>MTB reserves the right to use borrower's information for regulatory purposes (if required)</li><li>The Borrower hereby authorizes the Bank to debit all outstanding amounts including interest, charges, CIB charges as applicable from time to time and other charges from the Link Account of the Borrower.</li><li>If any provision hereof becomes invalid or unenforceable, the validity and enforceability of the remaining provisions shall not be affected or impaired.</li><li>The Bank reserves the right to change these terms and conditions at any time by notifying the Borrower. Any change in these terms and conditions will be communicated to the Borrower by email or SMS or both</li><li>Any notice given by the Bank regarding this loan shall be communicated through SMS, email, or both.</li><li>By accepting these terms and conditions the applicant is entering into a loan agreement with MTB.</li><li>I hereby declare that I have read and fully understood all the terms and conditions mentioned herein and hereby acknowledge and agree to all the terms and conditions. I give my informed permission to the bank to collect CIB Report using my personal information mentioned in the application form.</li><li>Refinance could be claimed as per eligibility</li><li>Customer verification would be conducted as per the guidance of e-KYC of Bangladesh Bank.</li><li>The borrower will inform the bank immediately of any change in his/her/their address or of the guarantor(s) or his / their profession.</li><li>The bank reserves the right to visit/inspect the business establishment/showroom/ shop/ goods/factory/warehouse, its operation periodically without client&rsquo;s prior consent/notice and visit report shall be preserved with copy to CHO</li><li>The bank, however, reserves the right to review the facility and/or revise its terms &amp; conditions including rate of interest and/or incorporate any other clause(s) and/or terminate the facility and/or call back money due there under during its currency at any time without assigning any reason whatsoever</li><li>The facility will be entertained within the purview of the credit norms/ restrictions set/ will be set and all rules, regulations and norms circulated by Bangladesh Bank &amp; all instructions, circulars &amp; directives issued by MTB from time to time shall be strictly followed.</li><li>For irregular and overdue situation in the account the Bank may, at its discretion, apply penal interest and the Bank reserves the right to set off between accounts.</li><li>In the event of default Bank reserves, the right to take any action to realize it&rsquo;s dues along with up to date interest including circulation of debt claim to the other lending institutions, Bangladesh Bank or any other regulatory bodies as well as for information to General Public through Print / Electronic media with or without the photograph of the borrower and the guarantor, if any.</li><li>If any adverse CIB report is found during the tenure of the loan the client must rectify the same immediately. In case of failure to rectify the same bank may callback the facility (ies) or withholds the drawings in the loan accounts.</li><li>Any material or adverse change in business condition will cause the amount due to the Bank from the client immediately repayable</li><li>The acceptance of the sanction shall constitute client&rsquo;s required acceptance &amp; authorization including undertaking to different requirements under the sanction which includes but not limited to:<ol style="list-style-type:lower-roman"><li>Mutual Trust Bank PLC is authorized to debit the account as may be warranted from time to time.</li><li>To abide by the terms and conditions imposed/to be imposed by Mutual Trust Bank PLC from time to time.</li></ol></li><li>This Agreement shall be governed, construed, interpreted, implemented and performed in accordance with the laws of Bangladesh</li><li>Any dispute(s) relating to the terms and conditions herein shall be settled amicably between the both Parties within 30 (thirty) Days&rsquo; of receipt of written notice of such dispute. In the event of failure to settle, either Party may refer the matter to Bangladesh International Arbitration Centre (BIAC) for settlement through mediation in accordance with BIAC Mediation Rules as under Arbitration Act, 2001. If a settlement cannot be reached within sixty (60) days following the appointment of the Mediator(s), such dispute shall be referred to arbitration in accordance with the provisions of the Arbitration Act, 2001 of Bangladesh. Each Party shall appoint its own arbitrator and the arbitrator of the Parties so appointed shall appoint a third arbitrator who shall be the chairman of the Arbitral Tribunal. The place of the Arbitration shall be Dhaka. The decision of the Arbitration shall be final and binding on the Parties hereto.</li></ol><p style="text-align:justify">&nbsp;</p><p style="text-align:justify">MTB reserves the right to amend, add, delete, upgrade, expand, and change the existing terms and conditions at any time in any manner without giving any prior notice to the User</p>""";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
        appBar: getAppbar(context, step, true, ref),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(S.of(context).please_fill_in, style: textSemiLarge),
                    Text(S.of(context).terms_conditions, style: textSemiLarge),
                    getTitleDivider(context, step),
                    SizedBox(
                      height: minHeight / 2,
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey)),
                        child: SingleChildScrollView(
                          child: Html(data: htmlTermsCondition),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: minHeight / 2,
                    ),
                    CheckboxListTile(
                      title: Text(
                        S.of(context).vertual_card_terms_checkbox,
                        style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                      ),
                      value: isAgree,
                      onChanged: (bool? value) {
                        setState(() {
                          isAgree = value!;
                        });
                      },
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: S.of(context).disagree,
                    isDefault: false,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    onPressed: isAgree
                        ? () async {
                            // Navigator.of(context).pushNamedAndRemoveUntil(
                            //     '/SignInAgent', (Route<dynamic> route) => false);
                            Navigator.of(context).pushNamed('/SuccessKYC');
                          }
                        : null,
                    text: S.of(context).agree,
                  ),
                ),
              ],
            )
          ],
        ));
  }

  _launchURL() async {
    Navigator.of(context).pushNamed(
      "/MicrositeContent",
      arguments: const Tuple3(
          'https://ibank.mutualtrustbank.com/cnt/hlp/ipharma.htm',
          "",
          "Terms & Conditions"),
    );
  }
}
