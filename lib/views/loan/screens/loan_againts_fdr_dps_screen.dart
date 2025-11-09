// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/extentions/extentions.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_limit_upgration/widgets/trailing_down_arrow_widget.dart';
import 'package:mtb_smart_banking/views/loan/commons/loan_commons.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/transfer/commons/own_account_card_transfer_common_widgets.dart';

class LoanAgaintsFdrDpsScreen extends StatefulWidget {
  const LoanAgaintsFdrDpsScreen({super.key});

  @override
  State<LoanAgaintsFdrDpsScreen> createState() =>
      _LoanAgaintsFdrDpsScreenState();
}

class _LoanAgaintsFdrDpsScreenState extends State<LoanAgaintsFdrDpsScreen> {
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
              extendedAppbar(
                  context, S.of(context).loan_againts_fdr_dps, false),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Container(
                          padding: const EdgeInsets.all(8.0),
                          width: double.infinity,
                          child: Column(
                            children: [
                              Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GestureDetector(
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(S.of(context).select_fdr_dps),
                                            const TrailingDownArrorWidget()
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(16),
                                          child: CustomDivider(
                                              dividerColor:
                                                  Colors.grey.shade300,
                                              horizontalPadding: 0),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text(
                                                'Total Deposited Balance'),
                                            Text(
                                                double.parse('234732742398')
                                                    .getCurrencyFormatedText(),
                                                style: textBody.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary,
                                                    fontWeight:
                                                        FontWeight.bold)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text('Maximum laon amount'),
                                              Text(
                                                  double.parse('50000')
                                                      .getCurrencyFormatedText(),
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      fontWeight:
                                                          FontWeight.bold))
                                            ],
                                          ),
                                          const VerticalDivider(
                                            width: 20,
                                            thickness: 1,
                                            indent: 20,
                                            endIndent: 0,
                                            color: Colors.grey,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              const Text('Interest Rate'),
                                              Text('8%',
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      fontWeight:
                                                          FontWeight.bold))
                                            ],
                                          )
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: CustomDivider(
                                            dividerColor: Colors.grey.shade300,
                                            horizontalPadding: 0),
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          IconButtonWIthBorder(
                                              icons: Icons.remove,
                                              buttonCallBack: () {}),
                                          SizedBox(
                                            height: 32,
                                            width: 140,
                                            child: TextField(
                                              keyboardType:
                                                  TextInputType.number,
                                              textAlign: TextAlign.center,
                                              decoration: InputDecoration(
                                                  border: InputBorder.none,
                                                  hintText: double.parse(
                                                          '50000')
                                                      .getCurrencyFormatedText()),
                                            ),
                                          ),
                                          IconButtonWIthBorder(
                                              icons: Icons.add,
                                              buttonCallBack: () {}),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: CustomDivider(
                                            dividerColor: Colors.grey.shade300,
                                            horizontalPadding: 0),
                                      ),
                                      TenorSelectionWidget(),
                                      Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: CustomDivider(
                                            dividerColor: Colors.grey.shade300,
                                            horizontalPadding: 0),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text('EMI'),
                                              Text(
                                                  double.parse('9600')
                                                      .getCurrencyFormatedText(),
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      fontWeight:
                                                          FontWeight.bold))
                                            ],
                                          ),
                                          const VerticalDivider(
                                            width: 20,
                                            thickness: 1,
                                            indent: 20,
                                            endIndent: 0,
                                            color: Colors.grey,
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              const Text('Total Paid Amount'),
                                              Text(
                                                  double.parse('57600')
                                                      .getCurrencyFormatedText(),
                                                  style: textBody.copyWith(
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.textPrimary ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      fontWeight:
                                                          FontWeight.bold))
                                            ],
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.buttonColorBlue),
                        child: Text(
                          S.of(context).apply_now,
                          style: textBody.copyWith(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}
