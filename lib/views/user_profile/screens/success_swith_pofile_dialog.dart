import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class SuccessSwithPofileDialog extends ConsumerStatefulWidget {
  GlobalResponse globalResponse;

  SuccessSwithPofileDialog({super.key, required this.globalResponse});

  @override
  ConsumerState<SuccessSwithPofileDialog> createState() =>
      _SuccessSwithPofileDialogState();
}

class _SuccessSwithPofileDialogState
    extends ConsumerState<SuccessSwithPofileDialog> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        await AppHelper.of(context).sesstionExpired(ref);

        return Future(() => false);
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
            child: Wrap(
          children: [
            Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.backgroundColor ??
                    Colors.white,
                borderRadius:
                    BorderRadius.circular(8.0), // Set the corner radius
              ),
              child: Column(
                children: [
                  Lottie.asset(
                      'assets/json/${widget.globalResponse.isValid! ? 'success_animation' : 'failed_animation'}.json',
                      height: 200.0),
                  SizedBox(
                    height: minHeight,
                  ),
                  Text(
                    widget.globalResponse.executionMessage!,
                    style: textTitle.copyWith(
                        color: Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary ??
                            Theme.of(context).colorScheme.primary),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: minHeight,
                  ),
                  MiniButton(
                    text: S.of(context).back_to_login,
                    onPressed: () async {
                      AppHelper.of(context).sesstionExpired(ref);
                    },
                  ),
                ],
              ),
            )
          ],
        )),
      ),
    );
  }
}
