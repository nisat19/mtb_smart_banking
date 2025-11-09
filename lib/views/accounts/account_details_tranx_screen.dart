/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/gradient_text.dart';
import 'package:mtb_smart_banking/views/accounts/account_details_screen.dart';
import 'package:mtb_smart_banking/views/accounts/account_transaction_screen.dart';
import 'package:mtb_smart_banking/views/school_fees/model/account_summary.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

// ignore: must_be_immutable
class AccountDetailsTrnxScreen extends StatefulWidget {
  late AccountData selectedAccount;
  AccountDetailsTrnxScreen({super.key, required this.selectedAccount});

  @override
  State<AccountDetailsTrnxScreen> createState() =>
      _AccountDetailsTrnxScreenState();
}

class _AccountDetailsTrnxScreenState extends State<AccountDetailsTrnxScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tabController = TabController(length: 2, vsync: this);

    // _tabController.animateTo(widget.type == 'FromOneTime' ? 0 : 1);
  }

  @override
  void dispose() {
    // Remove the observer when the widget is disposed
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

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
            extendedAppbar(context, S.of(context).account_details, false),
            Expanded(
              child: Column(
                children: [
                  Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 12),
                          decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.listCardPrimary ??
                                      Theme.of(context).colorScheme.primary,
                                  Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.listCardSecondary ??
                                      Theme.of(context).colorScheme.secondary,
                                ], //widget.selectedAccount.bgColors!,
                              ),
                              border: Border.all(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.listCardBorder ??
                                      Theme.of(context).colorScheme.primary,
                                  width: 1),
                              // image: DecorationImage(
                              //     image: AssetImage(
                              //         widget.selectedAccount.bgPattern!),
                              //     fit: BoxFit.fitHeight,
                              //     alignment: Alignment.centerRight),
                              borderRadius: const BorderRadius.all(Radius.circular(
                                  5))), // Adds a gradient background and rounded corners to the container
                          child: IntrinsicHeight(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Wrap(children: [
                                      //   Text(
                                      //       widget.selectedAccount
                                      //               .accountType ??
                                      //           '',
                                      //       style: textBody.copyWith(
                                      //           color: Colors.white,
                                      //           fontSize: 12)),
                                      // ]),

                                      Flexible(
                                        child: GradientText(
                                          widget.selectedAccount.accountType ??
                                              '',
                                          gradient: LinearGradient(
                                              colors: [
                                                Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.neoBasePrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                                Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.neoBaseSecondary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                              ],
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter),
                                          style: textBodyBold,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Text(
                                          widget.selectedAccount
                                                  .accountNumber ??
                                              '',
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.listCardTextPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary,
                                              fontWeight: FontWeight.bold)),
                                      const SizedBox(
                                        height: 16,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.listCardTertiary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(15))),
                                            child: Text(
                                              AppHelper.getCurrencyFormatedText(
                                                  double.parse(widget
                                                          .selectedAccount
                                                          .availableBalance ??
                                                      '0'),
                                                  widget.selectedAccount
                                                          .accountCurrency ??
                                                      S
                                                          .of(context)
                                                          .currency_bdt),
                                              style: textBody.copyWith(
                                                  color: Theme.of(context)
                                                          .extension<
                                                              CustomThemes>()
                                                          ?.listCardTextPrimary ??
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                    onPressed: () {
                                      print('nadia akbar qr is');
                                      /*shareQRCode(
                                          'https://www.google.com/?client=safari'); */
                                      String qrData =
                                          "Account Number: ${widget.selectedAccount.accountNumber}\nRouting Number: '1234567'\nBank Name: 'Mutual Trust Bank PLC'\nBranch: 'Mtb Tower Branch'\nAccount Holder: ${widget.selectedAccount.accountName}";
                                      showQRCodePopup(context, qrData);
                                    },
                                    icon: Icon(Icons.qr_code,
                                        color: Theme.of(context)
                                                .extension<CustomThemes>()
                                                ?.primaryAltarColor ??
                                            Theme.of(context)
                                                .colorScheme
                                                .primary)),
                              ],
                            ),
                          ))),
                  Card(
                    elevation: 0,
                    color: Theme.of(context)
                            .extension<CustomThemes>()
                            ?.bottomNavigationBarColor ??
                        Theme.of(context)
                            .colorScheme
                            .primary, //Colors.grey.shade200,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: TabBar(
                        padding: EdgeInsets.zero,
                        indicatorPadding: EdgeInsets.zero,
                        labelPadding: EdgeInsets.zero,
                        controller: _tabController,
                        tabs: const [
                          Tab(
                            height: 30,
                            child: Align(
                                alignment: Alignment.center,
                                child: Text("Details")),
                          ),
                          Tab(
                            height: 30,
                            child: Align(
                                alignment: Alignment.center,
                                child: Text("Transaction")),
                          )
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        AccountDetailsScreen(
                            selectedAccount: widget.selectedAccount),
                        AccountTransactionScreen(
                            selectedAccount: widget.selectedAccount),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget generateMyQr(String data, double size) {
    return QrImageView(
      data: data,
      version: QrVersions.auto,
      size: size,
      gapless: false,
      backgroundColor: Colors.white,
    );
  }

  void showQRCodePopup(BuildContext context, String qrData) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          title: const Text("QR Code"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  // ✅ Ensures the QR code has a fixed size
                  width: 200,
                  height: 200,
                  child: generateMyQr(qrData, 200.0),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Close the popup
                  },
                  child: const Text("Close"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
