/*
 * Created on Mon Oct 07 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/widget/gradient_text.dart';
import 'package:mtb_smart_banking/views/accounts/view_models/accounts_viewmodel.dart';
import 'package:mtb_smart_banking/views/pension_scheme/commons/no_data_found_widget.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final tapSelectedIndex = StateProvider<int>((ref) => -1);
final tapShowBalance = StateProvider<bool>((ref) => false);

class AccountListScreen extends ConsumerStatefulWidget {
  const AccountListScreen({super.key});

  @override
  ConsumerState<AccountListScreen> createState() => _AccountListScreenState();
}

class _AccountListScreenState extends ConsumerState<AccountListScreen> {
  final ScrollController _scrollController = ScrollController();
  final floatingVisibility = StateProvider((ref) => true);
  // List<List<Color>> cardBgColor = [];
  List<String> cardBgPattern = [];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      // Scrolling down
      ref.read(floatingVisibility.notifier).state = false;
    } else {
      // Scrolling up
      ref.read(floatingVisibility.notifier).state = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Set status bar to transparent
    // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //   statusBarColor: Colors.transparent, // Transparent status bar
    //   statusBarIconBrightness:
    //       Theme.of(context).extension<CustomThemes>()?.themeMode ??
    //           Brightness.dark, // Light icons for dark background
    // ));

    final buttonVisibility = ref.watch(floatingVisibility);
    final dataListAsync = ref.watch(accountSummaryProvider('ACCOUNTS'));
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
          floatingActionButton: AnimatedOpacity(
            opacity: buttonVisibility ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 500),
            child: Visibility(
              visible: buttonVisibility,
              child: FloatingActionButton.extended(
                onPressed: () async {
                  Navigator.of(context)
                      .pushNamed("/AddAccountView")
                      .then((value) => () {});
                },
                label: const Text("Add Account"),
                backgroundColor: Theme.of(context).colorScheme.primary,
                icon: const Icon(FontAwesomeIcons.plus, size: 14),
                elevation: 1,
              ),
            ),
          ),
          body: Column(
            children: [
              extendedAppbar(context, S.of(context).account_list, false,
                  titleSpace: 0),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: dataListAsync.when(
                      loading: () => builderLoader(
                          MediaQuery.of(context).size.height,
                          MediaQuery.of(context).size.width),
                      error: (error, stackTrace) {
                        return noDataFoundWidget(context, 'No Data Found');
                      },
                      data: (data) {
                        if (data.isEmpty) {
                          return noDataFoundWidget(context, 'No Data Found');
                        } else {
                          if (ref.read(tapSelectedIndex) != -1) {
                            data
                                    .elementAt(ref.read(tapSelectedIndex))
                                    .isBalanceVisible =
                                !data
                                    .elementAt(ref.read(tapSelectedIndex))
                                    .isBalanceVisible;
                          }
                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: data.length,
                            controller: _scrollController,
                            itemBuilder: (context, index) {
                              // if (cardBgColor.length != data.length) {
                              //   cardBgColor.add(AppHelper.colors.elementAt(
                              //       Random().nextInt(AppHelper.colors.length)));
                              cardBgPattern.add(AppHelper.patternImagePath());
                              // }
                              final item = data[index];
                              return accountInfo(
                                  context,
                                  item,
                                  [
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.listCardPrimary ??
                                        Theme.of(context).colorScheme.primary,
                                    Theme.of(context)
                                            .extension<CustomThemes>()
                                            ?.listCardSecondary ??
                                        Theme.of(context).colorScheme.secondary,
                                  ],
                                  index);
                            },
                          );
                        }
                      }),
                ),
              ),
            ],
          )),
    );
  }

  Widget accountInfo(
      BuildContext context, AccountData data, List<Color> colors, int index) {
    return GestureDetector(
      onTap: () async {
        data.bgColors = colors;
        data.bgPattern = cardBgPattern[index];
        Navigator.of(context)
            .pushNamed('/AccountDetailsTrnxScreen', arguments: data);
      },
      child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                  border: Border.all(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.listCardBorder ??
                          Theme.of(context).colorScheme.primary,
                      width: 1),
                  // image: DecorationImage(
                  //     image: AssetImage(cardBgPattern[index]),
                  //     fit: BoxFit.fitHeight,
                  //     alignment: Alignment.centerRight),
                  borderRadius: const BorderRadius.all(Radius.circular(
                      5))), // Adds a gradient background and rounded corners to the container
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: GradientText(
                          data.accountType ?? '',
                          gradient: LinearGradient(
                              colors: [
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.neoBasePrimary ??
                                    Theme.of(context).colorScheme.primary,
                                Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.neoBaseSecondary ??
                                    Theme.of(context).colorScheme.primary,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter),
                          style: textBodyBold,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Text(data.accountNumber ?? '',
                          style: textSmallBold.copyWith(
                              letterSpacing: 3,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.listCardTextPrimary ??
                                  Theme.of(context).colorScheme.primary,
                             )),
                      SizedBox(
                        height: minHeight * 1.5,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              ref.read(tapSelectedIndex.notifier).state = index;

                              setState(() {});
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 4),
                              decoration: BoxDecoration(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.listCardTertiary ??
                                      Theme.of(context).colorScheme.primary,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(15))),
                              child: Text(
                                data.isBalanceVisible
                                    ? AppHelper.getCurrencyFormatedText(
                                        double.parse(
                                            data.availableBalance ?? '0'),
                                        data.accountCurrency ??
                                            S.of(context).currency_bdt)
                                    : S.of(context).tap_for_balance,
                                style: textBodyBold.copyWith(
                                  fontSize: 12,
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.viewForBalanceColor ??
                                      Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ))),
    );
  }
}
