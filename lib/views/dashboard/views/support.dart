import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class SupportView extends StatefulWidget {
  const SupportView({super.key});

  @override
  State<SupportView> createState() => _SupportViewState();
}

class _SupportViewState extends State<SupportView> {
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
            extendedAppbar(context, S.of(context).support, false),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  width: double.infinity,
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        "assets/svg/call_center_headset.svg",
                        width: minHeight * 10,
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.primaryAltarColor ??
                            Theme.of(context).colorScheme.primary,
                      ),
                      SizedBox(
                        height: minHeight * 2,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          widgetTitle(
                            context,
                            S
                                .of(context)
                                .any_question_or_concerns_please_call_us,
                          ),
                          SizedBox(
                            height: minHeight,
                          ),
                          Text(
                            S.of(context).mtc_support_center,
                            style: textLarge.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          SizedBox(
                            height: minHeight,
                          ),
                          Container(
                            padding: EdgeInsets.all(minHeight / 2),
                            decoration:
                                CustomStyle.of(context).getCBoxdecortion(),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("16219",
                                    style: textMedium.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary)),
                                IconButton(
                                    onPressed: () async {
                                      await AppHelper.launchURL(
                                          "tel://16219");
                                    },
                                    icon: Icon(FontAwesomeIcons.squarePhoneFlip,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primaryAltarColor ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary))
                              ],
                            ),
                          ),
                          SizedBox(
                            height: minHeight,
                          ),
                          Container(
                            padding: EdgeInsets.all(minHeight / 2),
                            decoration:
                                CustomStyle.of(context).getCBoxdecortion(),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("09604016219",
                                    style: textMedium.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary)),
                                IconButton(
                                    onPressed: () async {
                                      await AppHelper.launchURL(
                                          "tel://09604016219");
                                    },
                                    icon: Icon(FontAwesomeIcons.squarePhoneFlip,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primaryAltarColor ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary))
                              ],
                            ),
                          ),
                          SizedBox(
                            height: minHeight * 2,
                          ),
                          widgetTitle(context, S.of(context).from_overseas),
                          SizedBox(
                            height: minHeight,
                          ),
                          Container(
                            padding: EdgeInsets.all(minHeight / 2),
                            decoration:
                                CustomStyle.of(context).getCBoxdecortion(),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("+8809604016219",
                                    style: textMedium.copyWith(
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.textPrimary ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary)),
                                IconButton(
                                    onPressed: () async {
                                      await AppHelper.launchURL(
                                          "tel://+8809604016219");
                                    },
                                    icon: Icon(FontAwesomeIcons.squarePhoneFlip,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primaryAltarColor ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary))
                              ],
                            ),
                          ),
                          SizedBox(
                            height: minHeight,
                          ),
                          Container(
                            padding: EdgeInsets.all(minHeight / 2),
                            decoration:
                                CustomStyle.of(context).getCBoxdecortion(),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "+8809666016219",
                                  style: textMedium.copyWith(
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context)
                                              .colorScheme
                                              .primary),
                                ),
                                IconButton(
                                    onPressed: () async {
                                      await AppHelper.launchURL(
                                          "tel://+8809666016219");
                                    },
                                    icon: Icon(FontAwesomeIcons.squarePhoneFlip,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primaryAltarColor ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary))
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
