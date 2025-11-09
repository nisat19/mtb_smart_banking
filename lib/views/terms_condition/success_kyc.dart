import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/state_variable.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class SuccessKYC extends ConsumerStatefulWidget {
  const SuccessKYC({super.key});

  @override
  ConsumerState<SuccessKYC> createState() => _SuccessKYCState();
}

class _SuccessKYCState extends ConsumerState<SuccessKYC> {
  int step = 9;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    List<String> trackingNo =
        ref.read(finalMsgStateProvider).trackingNo!.split(":");
// assets/shape.jpg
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
                                          style: textBody.copyWith(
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
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            AppHelper.personalDetail(
                                                S.of(context).name,
                                                ref
                                                        .read(
                                                            personalInfoDataState)
                                                        .name ??
                                                    ""),
                                            AppHelper.personalDetail(
                                                S.of(context).gender,
                                                ref
                                                        .read(
                                                            personalInfoDataState)
                                                        .gender ??
                                                    ""),
                                            AppHelper.personalDetail(
                                                S.of(context).nid,
                                                ref
                                                        .read(
                                                            personalInfoDataState)
                                                        .nID ??
                                                    ""),
                                            AppHelper.personalDetail(
                                                trackingNo[0],
                                                trackingNo[
                                                    trackingNo.length - 1]),
                                            SizedBox(height: minHeight),
                                          ],
                                        ),

                                        SizedBox(height: minHeight),
                                        // Text(
                                        //   ref
                                        //       .read(finalMsgStateProvider)
                                        //       .trackingNo!, // S.of(context).profile_created_successfully
                                        //   style: textMedium.copyWith(
                                        //       fontWeight: FontWeight.w600),
                                        // ),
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
                        // if (ref.read(productTypeState) == ProductType.LOAN)
                        //   Expanded(
                        //     child: CustomButton(
                        //       onPressed: () async {
                        //         Navigator.of(context).pushNamed('/LoanList');
                        //       },
                        //       text: S.of(context).req_new_loan,
                        //     ),
                        //   ),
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
