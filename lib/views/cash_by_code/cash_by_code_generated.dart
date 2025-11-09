import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:tuple/tuple.dart';

// ignore: must_be_immutable
class CashByCodeGeneratedScreen extends ConsumerStatefulWidget {
  // String cashCodeGenerated = '';
  late Tuple4<String, String, String, String> selectedCashByCodeData;
  CashByCodeGeneratedScreen({super.key, required this.selectedCashByCodeData});

  @override
  ConsumerState<CashByCodeGeneratedScreen> createState() =>
      _CashByCodeGeneratedScreen();
}

class _CashByCodeGeneratedScreen
    extends ConsumerState<CashByCodeGeneratedScreen> {
  late String mobileNumber;
  late String cardNumber;
  late String amount;
  late String cashByCodeGenerated;

  @override
  Widget build(BuildContext context) {
    //cashCode = widget.cashCodeGenerated;
    mobileNumber = widget.selectedCashByCodeData.item1;
    cardNumber = widget.selectedCashByCodeData.item2;
    amount = widget.selectedCashByCodeData.item3;
    cashByCodeGenerated = widget.selectedCashByCodeData.item4;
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
            extendedAppbar(context, S.of(context).cash_by_code, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 24),

                          // The code box with dashed border
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.white,
                                width: 2.0,
                                style: BorderStyle.solid,
                              ),
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            child: Text(
                              cashByCodeGenerated,
                              style: textBody.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 48),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Card Number Section
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.backgroundColor ??
                                  Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary,
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildInfoRow('Card Number', cardNumber),
                                buildInfoRow(
                                    'Beneficiary Mobile Number', mobileNumber),
                                buildInfoRow('Amount', amount),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Important Notes Section
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              'PLEASE NOTE THIS CODE & KEEP THIS CONFIDENTIAL',
                              style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                              ),
                              textAlign: TextAlign.left,
                            ),
                          ),
                          const SizedBox(height: 16),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              '- Only one cash code can be issued at a time.\n'
                              '- Code expires within 1 hour.\n'
                              '- Go to any MTB ATM to withdraw money using the code.',
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                              textAlign: TextAlign.left,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Bottom Buttons
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context)
                                .popAndPushNamed('/DashboardView');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.buttonDisable,
                            child: Text(
                              S.of(context).home,
                              style: textBody.copyWith(color: Colors.black),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            copyCodeToClipboard();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            color: Theme.of(context).colorScheme.primary,
                            child: Text(
                              'Copy',
                              style: textBody.copyWith(color: Colors.white),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: textBody.copyWith(
                  color: Theme.of(context)
                          .extension<CustomThemes>()
                          ?.textPrimary ??
                      Theme.of(context).colorScheme.primary),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: textBodyBold,
            ),
          ),
        ],
      ),
    );
  }

  // Function for code copying
  void copyCodeToClipboard() {
    copyToClipboard(cashByCodeGenerated);
  }

  void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));

    // Show a dialog or snack bar after copying
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(text),
          content: const Text("Copied to clipboard"),
          actions: [
            TextButton(
              child: Text("OK",
                  style: textBody.copyWith(
                      color: Theme.of(context)
                              .extension<CustomThemes>()
                              ?.textPrimary ??
                          Theme.of(context).colorScheme.primary)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
