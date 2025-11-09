/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/password/models/SuccessFailedDom.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CommonSuccessFailedScreen extends ConsumerStatefulWidget {
  SuccessFailedDom data;
  CommonSuccessFailedScreen({super.key, required this.data});

  @override
  ConsumerState<CommonSuccessFailedScreen> createState() =>
      _CommonSuccessFailedScreenState();
}

class _CommonSuccessFailedScreenState
    extends ConsumerState<CommonSuccessFailedScreen> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        Navigator.of(context).pushNamedAndRemoveUntil(
            widget.data.backRoute != null ? widget.data.backRoute! : '/DashboardView',
            (Route<dynamic> route) => false);
        return Future(() => false);
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            color:Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: minHeight * 2),
                  Lottie.asset(
                      'assets/json/${widget.data.isSuccess ? 'success_animation' : 'failed_animation'}.json',
                      height: 200.0),
                  SizedBox(height: minHeight * 3),
                  SizedBox(
                    width: double.infinity,
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        widget.data.title,
                        textAlign: TextAlign.center,
                        style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary,fontSize: 24, fontWeight: FontWeight.bold)
                  
                      ),
                    ),
                  ),
                  SizedBox(height: minHeight),
                  Text(
                    widget.data.message,
                    textAlign: TextAlign.center,
                    style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                  ),
                  if (widget.data.isSuccess)
                    Column(
                      children: [
                        SizedBox(height: minHeight * 4),
                        Text(S.of(context).green_banking_msg,
                            textAlign: TextAlign.center,
                            style: textSmall.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.primaryAltarColor ??
                                    Theme.of(context).colorScheme.primary)),
                      ],
                    ),
                  SizedBox(height: minHeight * 4),
                  MiniButton(
                    onPressed: () async {
                      AppHelper.unfocus();
                      widget.data.buttonType == ButtonType.home
                          ? Navigator.of(context).pushNamedAndRemoveUntil(
                              '/DashboardView', (Route<dynamic> route) => false)
                          : AppHelper.of(context).sesstionExpired(ref);
                    },
                    text: capitalizeFirstLetter(widget.data.buttonType.name),
                    color: Theme.of(context).colorScheme.primary,
                    radius: 16,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  //Make First Char To String
  String capitalizeFirstLetter(String text) {
    if (text.isEmpty) {
      return text; // Return the original string if it's empty
    }
    return text[0].toUpperCase() + text.substring(1);
  }
}
