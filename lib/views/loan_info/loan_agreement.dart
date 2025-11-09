import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/route_argument.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/product/required_documents.dart';
import 'package:intl/intl.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_institute.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class LoanAgreement extends ConsumerStatefulWidget {
  const LoanAgreement({super.key});

  @override
  ConsumerState<LoanAgreement> createState() => _LoanAgreementState();
}

class _LoanAgreementState extends ConsumerState<LoanAgreement> {
  bool agreed = false;
  final formatCurrency = NumberFormat.simpleCurrency();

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
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  if (int.parse(ref.read(maxAllocatedScore)) >
                                      0)
                                    Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              'assets/png/reward.png',
                                              alignment: Alignment.center,
                                              height: 80,
                                            ),
                                          ],
                                        ),
                                        Text(
                                          S.of(context).congratulation,
                                          style: textMedium.copyWith(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(
                                          height: minHeight * 2,
                                        ),
                                      ],
                                    ),
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          S.of(context).day_light_concent_title,
                                          style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                        ),
                                      ),
                                      // Text(
                                      //   " ${S.of(context).day_light_loan}",
                                      //   style: textBody.copyWith(
                                      //       fontWeight: FontWeight.bold),
                                      // ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5.5),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: listItems([
                                        ApplyItem(
                                            title: S
                                                .of(context)
                                                .day_light_concent_body_1,
                                            description:
                                                '(${S.of(context).if_any})'),
                                        ApplyItem(
                                            title: S
                                                .of(context)
                                                .day_light_concent_body_2,
                                            description:
                                                '(${S.of(context).if_any})'),
                                        ApplyItem(
                                            title: S
                                                .of(context)
                                                .day_light_concent_body_3,
                                            description:
                                                '(${S.of(context).if_any})'),
                                        ApplyItem(
                                            title: S
                                                .of(context)
                                                .day_light_concent_body_4,
                                            description:
                                                '(${S.of(context).if_any})'),
                                        ApplyItem(
                                            title: S
                                                .of(context)
                                                .day_light_concent_body_5,
                                            description:
                                                '(${S.of(context).if_any})'),
                                      ], false),
                                    ),
                                  ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                  Text(
                                    S.of(context).max_loan_amount,
                                    style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                  ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                  Text(
                                    'BDT ${AppHelper.formateCurrency(ref.read(maxAllocatedScore))}',
                                    style: textLarge.copyWith(fontSize: 30),
                                  ),
                                  SizedBox(
                                    height: minHeight,
                                  ),
                                  if (int.parse(ref.read(maxAllocatedScore)) ==
                                      0)
                                    Text(
                                      S.of(context).not_eligible_for_loan,
                                      style:
                                          textTitle.copyWith(color: Colors.red),
                                    ),
                                ],
                              ),
                              Row(
                                children: [
                                  Checkbox(
                                    activeColor:
                                        Theme.of(context).colorScheme.primary,
                                    value: agreed,
                                    onChanged:
                                        int.parse(ref.read(maxAllocatedScore)) >
                                                0
                                            ? (bool? value) {
                                                setState(() {
                                                  agreed = value!;
                                                });
                                              }
                                            : null,
                                  ),
                                  Expanded(
                                      child: Text(
                                    S.of(context).checkbox_agreement,
                                    softWrap: true,
                                    style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                                  ))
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
                            text: S.of(context).disagree,
                            isDefault: false,
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            onPressed: agreed
                                ? () async {
                                    ref
                                        .read(loanOpeningAmountState.notifier)
                                        .state = ref.read(maxAllocatedScore);
                                    Navigator.of(context).pushNamed(
                                        '/NIDCapture',
                                        arguments: RouteArgument(id: 1));
                                  }
                                : null,
                            text: S.of(context).agree,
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
