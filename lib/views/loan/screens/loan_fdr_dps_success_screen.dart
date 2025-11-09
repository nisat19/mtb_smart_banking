import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/loan/dom/loan_response_dom.dart';
import 'package:flutter/services.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

// ignore: must_be_immutable
class LoanFdrDpsSuccessScreen extends StatelessWidget {
  late LoanFdrDpsResponseData loanSuccessResponse;
  LoanFdrDpsSuccessScreen({super.key, required this.loanSuccessResponse});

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
            extendedAppbar(context, S.of(context).loan_againts_fdr_dps, false,
                centerTitle: true, automaticallyLeading: false),
            Expanded(
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).success,
                      style: textBody.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset(
                          "assets/png/success.png",
                          fit: BoxFit.contain,
                          height: 100,
                        )),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        loanSuccessResponse.notes!,
                        style: textSmall.copyWith(
                            fontSize: 14,
                            color: Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        DottedBorder(
                          color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                          strokeWidth: 2,
                          dashPattern: const [6, 3, 4, 2],
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'Ticket ID : ${loanSuccessResponse.ticketNo}',
                              style: textBody.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary),
                            ),
                          ),
                        ),
                        IconButton(
                            onPressed: () async {
                              await Clipboard.setData(ClipboardData(
                                  text: loanSuccessResponse.ticketNo!));
                              if (context.mounted) {
                                AppHelper.showSnackbar(
                                    context, 'Ticked ID copied!');
                              }
                            },
                            iconSize: 32,
                            icon: Icon(
                              Icons.copy_all,
                              color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,
                            ))
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    MiniButton(
                      text: S.of(context).home,
                      isDefault: true,
                      color: Theme.of(context).colorScheme.primary,
                      onPressed: () {},
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
