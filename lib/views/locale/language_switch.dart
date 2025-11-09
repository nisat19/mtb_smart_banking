// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/main.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/miscellaneous/LanguageChangeProvider.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

String languageCode = 'bn';

class LanguageSwitch extends ConsumerStatefulWidget {
  const LanguageSwitch({super.key});

  @override
  ConsumerState<LanguageSwitch> createState() => _LanguageSwitchState();
}

class _LanguageSwitchState extends ConsumerState<LanguageSwitch> {
  int selectedIndex = 0;
  List choiceLanguageContent = [
    "বাংলা",
    "English",
  ];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      loadPreviusData();
      setState(() {});
    });
    super.initState();
  }

  Future<void> loadPreviusData() async {
    final prefs = await SharedPreferences.getInstance();
    String? value = prefs.get('lanValue') as String?;
    // await prefs.remove('lanValue');
    if (value == 'en') {
      selectedIndex = 1;
    }
  }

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
            extendedAppbar(context, S.of(context).switch_language, false,
                actions: []),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).choice_your_language,
                            style: textSemiLarge.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          getTitleDivider(context, 0),
                          const SizedBox(
                            height: textfieldgap,
                          ),
                          Expanded(
                            child: Center(
                              child: GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: (1 / 1),
                                  ),
                                  itemCount: 2,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    return InkWell(
                                      onTap: () {
                                        setState(() {
                                          selectedIndex = index;
                                          LanguageChangeProvider langProvider =
                                              LanguageChangeProvider();
                                          if (selectedIndex == 0) {
                                            langProvider.changeLocale("bn");
                                          } else {
                                            langProvider.changeLocale("en");
                                          }
                                          ref
                                              .read(languageChangeProvider
                                                  .notifier)
                                              .state = langProvider;
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(10),
                                        margin: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).cardColor,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          boxShadow: [
                                            BoxShadow(
                                                color: selectedIndex == index
                                                    ? Colors.grey
                                                    : Colors.white,
                                                blurRadius: 0,
                                                spreadRadius: 1)
                                          ],
                                        ),
                                        child: Stack(children: [
                                          Center(
                                            child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Container(
                                                    height: 65,
                                                    width: 65,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      border: Border.all(
                                                          color:
                                                              Theme.of(context)
                                                                  .colorScheme
                                                                  .primary,
                                                          width: 1),
                                                    ),
                                                    alignment: Alignment.center,
                                                    child: index == 0
                                                        ? Image.asset(
                                                            'assets/lang/bn.png',
                                                            width: 36,
                                                            height: 36,
                                                          )
                                                        : SvgPicture.asset(
                                                            'assets/lang/eng.svg',
                                                            width: 36,
                                                            height: 36,
                                                          ),
                                                  ),
                                                  const SizedBox(height: 15),
                                                  Text(choiceLanguageContent[
                                                      index]),
                                                ]),
                                          ),
                                          selectedIndex == index
                                              ? Positioned(
                                                  top: 0,
                                                  right: 0,
                                                  child: Icon(
                                                      Icons.check_circle,
                                                      color: Theme.of(context)
                                                              .extension<
                                                                  CustomThemes>()
                                                              ?.primaryAltarColor ??
                                                          Theme.of(context)
                                                              .colorScheme
                                                              .primary,
                                                      size: 25),
                                                )
                                              : const SizedBox(),
                                        ]),
                                      ),
                                    );
                                  }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  CustomButton(
                    text: S.of(context).done,
                    onPressed: () {
                      if (selectedIndex == 0) {
                        _handleStartScreen("bn");
                      } else {
                        _handleStartScreen("en");
                      }
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleStartScreen(String lng) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lanValue', lng);
    languageCode = lng;
    Navigator.of(context).pop();
  }
}
