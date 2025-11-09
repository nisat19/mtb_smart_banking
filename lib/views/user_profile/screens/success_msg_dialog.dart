import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class SuccessMsgDialog extends ConsumerStatefulWidget {
  String msg;
  SuccessMsgDialog({super.key, required this.msg});

  @override
  ConsumerState<SuccessMsgDialog> createState() => _SuccessMsgDialogState();
}

class _SuccessMsgDialogState extends ConsumerState<SuccessMsgDialog> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
          child: Wrap(
        children: [
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,// Container background color
              borderRadius: BorderRadius.circular(8.0), // Set the corner radius
            ),
            child: Column(
              children: [
                Text(
                  widget.msg, // "Successfully Switched to\nTransation Mode",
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
    );
  }
}
