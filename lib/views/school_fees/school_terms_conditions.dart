import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_institute.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class SchoolTermsConditions extends StatefulWidget {
  String type;
  SchoolTermsConditions({super.key, required this.type});

  @override
  State<SchoolTermsConditions> createState() => _SchoolTermsConditionsState();
}

class _SchoolTermsConditionsState extends State<SchoolTermsConditions> {
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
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
              extendedAppbar(context, S.of(context).terms_conditions, false),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Card(
                          elevation: 1,
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    S.of(context).payment_policy,
                                    style: textTitle.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                  ),
                                  getTitleDivider(context, 0),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                  Column(
                                    children: applyListItems([
                                      ApplyItem(
                                          title:
                                              'The Cardholder agrees to pay the Bank upon the request of the Bank an annual fee as prescribed by the Bank for the Card when issued and on each subsequent anniversary.'),
                                      ApplyItem(
                                        title:
                                            'The Cardholder agrees to pay the Current Balance or the Minimum Amount Due specified in the Statement by the Payment Due Date. The Cardholder shall incur no Financial Charge (excluding Cash Advance) if the payment of the Current balance is received by the Bank on or before the Payment Due Date',
                                      ),
                                      ApplyItem(
                                          title:
                                              'If the Cardholder fails to pay the Minimum Amount Due by the Payment Due Date, a flat Late Payment Charge as prevailing from time to time will be levied.'),
                                      ApplyItem(
                                          title:
                                              'Payments (whatever the mode is) will be treated as made on the date on which the payments are actually received by the Bank in the ordinary course of business.'),
                                      ApplyItem(
                                          title:
                                              'Non-receipt of Statement of Account shall not be construed by the Cardholder to be a reason for non-payment of dues in time. The Bank cannot be held liable for non-receipt of statement due to unforeseen circumstances and circumstances beyond the Bank\'s control.'),
                                      ApplyItem(
                                          title:
                                              'The payment by the Cardholder of any sum to the Bank in respect of any Statement of Account shall constitute binding and conclusive evidence of the acceptance by the Cardholder of the entries shown on that Statement of Account.'),
                                    ], false, fontSize: 14),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              text: S.of(context).cancel,
                              isDefault: false,
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          ),
                          Expanded(
                            child: CustomButton(
                              onPressed: () async {
                                // Navigator.of(context).pushNamedAndRemoveUntil(
                                //     '/SignInAgent', (Route<dynamic> route) => false);
                                Navigator.of(context).pushNamed(
                                    '/ServiceInstitute',
                                    arguments: Tuple3("FEES",
                                        S.of(context).tuition_fee, "REGULAR"));
                              },
                              text: S.of(context).next,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
