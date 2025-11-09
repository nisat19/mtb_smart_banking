import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/route_argument.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/product/product_constant.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class CompleteKYC extends ConsumerStatefulWidget {
  const CompleteKYC({super.key});

  @override
  ConsumerState<CompleteKYC> createState() => _CompleteKYCState();
}

class _CompleteKYCState extends ConsumerState<CompleteKYC> {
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
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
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
                                          S.of(context).congratulation,
                                          style: textMedium.copyWith(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(height: minHeight * 4),
                                        Text(
                                          ref
                                              .read(finalMsgStateProvider)
                                              .msg!, // S.of(context).new_loan_eligible
                                          textAlign: TextAlign.center,
                                          style: textBodyBold.copyWith(
                                              color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                        ),
                                        SizedBox(height: minHeight),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16.0),
                                          child: Divider(
                                            color: Colors.grey.shade400,
                                          ),
                                        ),
                                        SizedBox(height: minHeight),
                                        AppHelper.of(context).personalInfoList(
                                            ref.read(finalMsgStateProvider)),
                                        SizedBox(height: minHeight),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                ],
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
                            text: S.of(context).home,
                            isDefault: false,
                            onPressed: () {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                  '/Products', (Route<dynamic> route) => false);
                            },
                          ),
                        ),
                        if (ref.read(productTypeState) == ProductType.LOAN)
                          Expanded(
                            child: CustomButton(
                              onPressed: () async {
                                Navigator.of(context).pushNamed('/LoanList',
                                    arguments: RouteArgument(id: 1));
                              },
                              text: S.of(context).req_new_loan,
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
