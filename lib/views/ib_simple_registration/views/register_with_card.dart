import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class RegisterWithCard extends ConsumerStatefulWidget {
  const RegisterWithCard({super.key});

  @override
  ConsumerState<RegisterWithCard> createState() => _RegisterWithCardState();
}

class _RegisterWithCardState extends ConsumerState<RegisterWithCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
              Colors.white,
      body: Column(
        children: [
          extendedAppbar(
              context, S.of(context).register_with_card, false),
          Expanded(
              child: Column(
            children: [
               Text(S.current.register_with_card),
              SizedBox(
                height: minHeight,
              ),
              // CustomButton(text: S.current.registration_method),
              SizedBox(
                height: minHeight,
              ),
            ],
          ))
        ],
      ),
    );
  }
}
