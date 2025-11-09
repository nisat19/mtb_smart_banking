import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/route_argument.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class SuccessLoan extends StatefulWidget {
  const SuccessLoan({super.key});

  @override
  State<SuccessLoan> createState() => _SuccessLoanState();
}

class _SuccessLoanState extends State<SuccessLoan> {
  int step = 9;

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
              extendedAppbar(context, S.of(context).title, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(S.of(context).kyc_completed,
                                style: textSemiLarge),
                            Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Divider(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    thickness: 2,
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Divider(
                                    color: Colors.redAccent.shade400,
                                    thickness: 2,
                                  ),
                                )
                              ],
                            ),
                            Expanded(
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: <Widget>[
                                          Container(
                                              padding: const EdgeInsets.all(20),
                                              decoration: BoxDecoration(
                                                color: Colors.green.shade50,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Image.asset(
                                                "assets/png/success.png",
                                                fit: BoxFit.contain,
                                                height: 150,
                                              )),
                                          SizedBox(height: minHeight * 3),
                                          Text(
                                            S
                                                .of(context)
                                                .profile_created_successfully,
                                            style: textLarge.copyWith(
                                                color: Colors.green.shade400),
                                          ),
                                          SizedBox(height: minHeight * 4),
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              S.of(context).new_loan_eligible,
                                              textAlign: TextAlign.center,
                                              style: textSemiLarge.copyWith(
                                                  fontSize: 18),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: S.of(context).home,
                            isDefault: false,
                            onPressed: () {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                  '/Products', (Route<dynamic> route) => false);
                            },
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            onPressed: () async {
                              Navigator.of(context).pushNamed('/NIDCapture',
                                  arguments: RouteArgument(id: 1));
                            },
                            text: S.of(context).next,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          )),
    );
  }
}
