import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/airport_service/screens/AirportServiceRequestListScreen.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

/*
 * Created on Tue Dec 24 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

// ignore: must_be_immutable
class AirportServiceTermsConditionScreen extends ConsumerWidget {
  AirportServiceType airportServiceType;
  final isTermsAgreedProvider = StateProvider<bool>((ref) {
    return false;
  });
  AirportServiceTermsConditionScreen(
      {super.key, required this.airportServiceType});

  String pickDropTerms =
      '''<p><strong>INTRODUCTION</strong></p><p>We request you to read the following Terms and Conditions governing the use of Mutual Trust Bank Credit Card. If you do not understand any of them, please feel free to contact us. By signing on the signature line at the end of these Terms and Conditions, you shall be bound by these Terms and Conditions.</p><p>The Bank reserves every right to issue or reject any request for the issuance of a card without assigning any reason, and the Bank might employ verification agencies to verify the authenticity of the stated information in the application form.</p><ul><li>Airport Pick and Drop Service are offering to MTB Visa Signature Credit card and MTB MasterCard World Credit Card Holders.</li><li>This service is applicable for international flights only.</li><li>Card Holder Need to notify us at least 48 hours before travel.</li><li>For re scheduling or cancelation Card Holder Need to notify us at least 12 hours before travel</li><li><p>Complimentary Airport Pick & Drop Service will be applicable only within Dhaka city while travelling from and to Hazrat Shahjalal International Airport (HSIA), Dhaka.</p><p></p></li></ul><p><strong>1. NOTICES</strong></p><p>1.1 Instructions sent by the Customer to the Bank through facsimile communication shall be considered valid and binding on the Cardholder and the Bank may act upon instructions conveyed through this method. The Bank may use the originals of the facsimile transmissions received by the Bank and printed out on its receiving machine as evidence in any court of law.</p><p>1.2 All Card, PIN, Statement of Account, demands or any other communication under these Terms and Conditions may be delivered personally or sent by courier or ordinary post to the last known billing or any other address of the Customer and such communication shall be deemed to be to have been served on the Customer on the day of delivery if delivered by hand and on the next business day after dispatch, if sent by courier or by post.</p><p>1.3 All communications under these Terms and Conditions sent to the Customer and/or Nominated Cardholder shall be deemed to be communication sent to both.</p><p></p><p><strong>2.GENERAL</strong></p><p>a) In case of change in the schedule Arrival or Departure, it is the sole responsibility of the Customer to ensure that this change is communicated to the relevant authorities.<br>b) The Bank shall not be liable for any act done in good faith and without negligence upon the Customer\\'s instructions or receipt of any information from third party or source having prejudicial effect on the interest of the Bank and/or the Customer.<br>c) The Customer authorizes the Bank at its discretion to record any such instruction and to use such records as reference.<br>d) Each of these Terms and Conditions are several and distinct from one another and if any time any one or more of such Terms and Conditions becomes invalid, illegal or unenforceable, the validity, legality of the enforceability of the remaining provisions shall not in any way be affected or impaired thereby.</p><p>e) The Bank shall have the right to check the service request when reasonably necessary without reference to them/him/her.</p><p>f) It is the sole responsibility of the Customer to appraise all the terms and conditions associated with the airport pick and drop service to all relevant cardholders.</p><p></p><p><strong>3.VARIATION OF TERMS</strong></p><p>i. The Bank may from time to time change the Terms and Conditions giving a 30-day notice period to customer. The revised Terms & Conditions will be displayed in the bank\\'s website.<br>ii. Retention or use of the Card after the effective date of any such change of Terms and Conditions shall be deemed to constitute acceptance of such changes without reservation by the Cardholder. If the Customer does not accept the proposed change, the Cardholders must terminate use of the Card by giving prior written notice to the effective date and clause 9 shall henceforth be operative.</p><p></p><p><strong>4.GOVERNING LAW</strong></p><p>The Terms and Conditions are governed by and shall be construed in accordance with the laws applicable in Bangladesh and the Cardholder hereby submits irrevocably to the non-exclusive jurisdiction of the courts of Bangladesh. Such submission shall however not prejudice the rights of the Bank to bring proceedings against Cardholder in any other jurisdiction.</p><p></p><p><strong>5.SMS & EMAIL SERVICES</strong></p><p>The Bank may send alerts to Cardholders relating schedule Arrival or Departure and Transactions over his/her mobile number or through email using contact information provided by the Cardholder in the application form, provided that: (i) the Bank shall provide prior notice to the Cardholder and obtain the Cardholder’s consent to receive such alerts, (ii) the Bank shall provide each Cardholder who consents to receive such alerts a means of opting out of receiving future alerts and shall not send any further alerts to a Cardholder after a Cardholder has opted out; (iii) such alerts shall not include marketing or promotional messages; and (iv) such alerts shall otherwise comply with the requirements of applicable law.</p><p></p><p>The Customer hereby agrees and accepts the above Terms and Conditions and hereby signed.</p><p>I/We have read and understood the above mentioned statements, terms & conditions. We hereby confirm that all the information we have provided in the application form is accurate, complete, and true.</p>''';

  String meetGreetTerms =
      '''<p><strong>INTRODUCTION</strong></p> <p>We request you to read the following Terms and Conditions governing the use of Mutual Trust Bank Credit Card. If you do not understand any of them, please feel free to contact us. By applying this request you shall be bound by these Terms and Conditions.</p> <p>The Bank reserves every right to issue or reject any request without assigning any reason, and the Bank might verification agencies to verify the authenticity of the stated information. Airport Meet and Greet Service are offering to MTB Visa platinum,MTB Visa Signature Credit card and MTB MasterCard World Credit Card Holders.</p> <p>This service is applicable for international flights only.</p> <p>Card Holder Need to notify us at least 48 hours before travel.For re scheduling or cancelation Card Holder Need to notify us at least 12 hours before travel.</p> <p>Complimentary Airport Meet and Greet Service will be applicable only Hazrat Shahjalal International Airport (HSIA), Dhaka.</p> <p></p> <p><strong>1. NOTICES</strong></p> <p>1.1. Instructions sent by the Customer to the Bank through facsimile communication shall be considered valid and binding on the Cardholder and the Bank may act upon instructions conveyed through this method. The Bank may use the originals of the facsimile transmissions received by the Bank and printed out on its receiving machine as evidence in any court of law.</p> <p>1.2. All communications under these Terms and Conditions sent to the Customer and/or Nominated Cardholder shall be deemed to be communication sent to both.</p> <p></p> <p><strong>2. GENERAL</strong></p> <p>a) In case of change in the schedule service, it is the sole responsibility of the Customer to ensure that this change is communicated to the relevant authorities.</p> <p>b) The Bank shall not be liable for any act done in good faith and without negligence upon the Customer\\'s instructions or receipt of any information from third party or source having prejudicial effect on the interest of the Bank and/or the Customer.</p> <p>c) The Customer authorizes the Bank at its discretion to record any such instruction and to use such records as reference.</p> <p>d) Each of these Terms and Conditions are several and distinct from one another and if any time any one or more of such Terms and Conditions becomes invalid, illegal or unenforceable, the validity, legality of the enforceability of the remaining provisions shall not in any way be affected or impaired thereby.</p> <p>e) The Bank shall have the right to check the service request when reasonably necessary without reference to them/him/her.</p> <p>f) It is the sole responsibility of the Customer to appraise all the terms and conditions associated with the airport meet and greet service to all relevant cardholders.</p> <p></p> <p><strong>3. VARIATION OF TERMS</strong></p> <p>i. The Bank may from time to time change the Terms and Conditions giving a 30-day notice period to customer. The revised Terms Conditions will be displayed in the bank\\'s website.</p> <p>ii. Retention or use of the Card after the effective date of any such change of Terms and Conditions shall be deemed to constitute acceptance of such changes without reservation by the Cardholder. If the Customer does not accept the proposed change, the Cardholders must terminate use of the Card by giving prior written notice to the effective date and clause 9 shall henceforth be operative.</p> <p></p> <p><strong>4. GOVERNING LAW</strong></p> <p>The Terms and Conditions are governed by and shall be construed in accordance with the laws applicable in Bangladesh and the Cardholder hereby submits irrevocably to the non-exclusive jurisdiction of the courts of Bangladesh. Such submission shall however not prejudice the rights of the Bank to bring proceedings against Cardholder in any other jurisdiction.</p> <p></p> <p></p> <p>The Bank may send alerts to Cardholders relating schedule Arrival or Departure and Transactions over his/her mobile number or through email using contact information provided by the Cardholder in the application form, provided that: (i) the Bank shall provide prior notice to the Cardholder and obtain the Cardholder’s consent to receive such alerts, (ii) the Bank shall provide each Cardholder who consents to receive such alerts a means of opting out of receiving future alerts and shall not send any further alerts to a Cardholder after a Cardholder has opted out; (iii) such alerts shall not include marketing or promotional messages; and (iv) such alerts shall otherwise comply with the requirements of applicable law.</p> <p></p> <p>The Customer hereby agrees and accepts the above Terms and Conditions and hereby signed.</p> <p></p> <p>I/We have read and understood the above mentioned statements, terms conditions. We hereby confirm that all the information we have provided in the application form is accurate, complete, and true.</p> <p></p> <p></p>''';
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isTermsAgreed = ref.watch(isTermsAgreedProvider);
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
            extendedAppbar(context, S.of(context).terms_conditions, true),
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Required Information & Document',
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary),
                    ),
                  ),
                  Expanded(
                      child: Padding(
                    padding: const EdgeInsets.only(
                        left: 8.0, right: 8.0, bottom: 8.0),
                    child: Container(
                      //     color: Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                      // Colors.white,
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.shade400,
                          ),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(5.0))),
                      child: SingleChildScrollView(
                          child: Html(
                              style: {
                            'html': Style(
                              textAlign: TextAlign.justify,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary,
                            ),
                          },
                              data: airportServiceType ==
                                      AirportServiceType.airportPicknDrop
                                  ? pickDropTerms
                                  : meetGreetTerms)),
                    ),
                  )),
                  CheckboxListTile(
                      value: isTermsAgreed, // Initial value for the checkbox
                      onChanged: (bool? value) {
                        ref.read(isTermsAgreedProvider.notifier).state =
                            value ?? false;
                      },
                      controlAffinity: ListTileControlAffinity
                          .leading, // Checkbox is leading
                      contentPadding: EdgeInsets
                          .zero, // Removes extra padding around the content
                      title: Text(
                        S.of(context).terms_condition_agree,
                        style: textSmallBold.copyWith(
                            color: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary),
                      ),
                      activeColor: Theme.of(context)
                          .colorScheme
                          .primary
                          .withOpacity(0.5)),
                  CustomButton(
                    onPressed: isTermsAgreed
                        ? () {
                            Navigator.of(context).pushNamed(
                                '/AirportServiceNewRequestScreen',
                                arguments: {
                                  airportServiceType,
                                });
                          }
                        : null,
                    text: S.of(context).next,
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.primaryAltarColor ??
                        Theme.of(context).colorScheme.primary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
