import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/model/source_account_model.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:mtb_smart_banking/views/virtual_card/model/virtual_card_model.dart';
import 'package:tuple/tuple.dart';

class VirtualCardTermsView extends ConsumerStatefulWidget {
  Tuple3<CardType, CardProducts, AccountInfoData?> args;

  VirtualCardTermsView({super.key, required this.args});

  @override
  ConsumerState<VirtualCardTermsView> createState() =>
      _VirtualCardTermsViewState();
}

class _VirtualCardTermsViewState extends ConsumerState<VirtualCardTermsView> {
  late OverlayEntry loader;
  bool rememberState = false;
  String? promotImage;

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      loader = AppHelper.overlayLoader(context);
    });
    super.initState();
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
            extendedAppbar(context, S.of(context).new_virtual_card, false),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            (widget.args.item2.productTypeId ?? "1") == "1"
                                ? S.of(context).virtual_card_terms_debit_title
                                : S
                                    .of(context)
                                    .virtual_card_terms_prepaid_title,
                            textAlign: TextAlign.center,
                            style: textTitle.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                          ),
                          Expanded(
                              child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade400,
                                  ),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(5.0))),
                              child: SingleChildScrollView(
                                  child: Html(
                                      style: {
                                    'html': Style(
                                      textAlign: TextAlign.justify,
                                      color: Theme.of(context)
                                              .extension<CustomThemes>()
                                              ?.textPrimary ??
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                  },
                                      data: (widget.args.item2.productTypeId ??
                                                  "1") ==
                                              "1"
                                          ? S
                                              .of(context)
                                              .virtual_card_terms_debit_detail
                                          : S
                                              .of(context)
                                              .virtual_card_terms_prepaid_detail)),
                            ),
                          )),
                          CheckboxListTile(
                            title: Text(
                              S.of(context).vertual_card_terms_checkbox,
                              style: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                            ),
                            value: rememberState,
                            onChanged: (bool? value) {
                              setState(() {
                                rememberState = value!;
                              });
                            },
                            contentPadding: EdgeInsets.zero,
                            controlAffinity: ListTileControlAffinity.leading,
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                    ),
                  ),
                  CustomButton(
                    text: S.of(context).next,
                    onPressed: rememberState
                        ? () {
                            Navigator.of(context).pushNamed(
                                "/VirtualCardCustomer",
                                arguments: widget.args);
                          }
                        : null,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
