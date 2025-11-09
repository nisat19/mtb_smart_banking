import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/cards/models/card_summary.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

final errorMsgProvider = StateProvider<String>((ref) => '');

class CardPanCheckModal extends ConsumerStatefulWidget {
  CardPannCheckCallback callback;
  AvailableCardData data;
  String cardPanNumber;
  CardPanCheckModal(
      {required this.callback,
      required this.data,
      required this.cardPanNumber,
      super.key});

  @override
  ConsumerState<CardPanCheckModal> createState() => _CardPanCheckModalState();
}

class _CardPanCheckModalState extends ConsumerState<CardPanCheckModal> {
  String verificationCode = '';
  int errorCount = 0;
  String errorMsg = '';

  @override
  Widget build(BuildContext context) {
    errorMsg = ref.watch(errorMsgProvider);
    List<String> cardAry = widget.data.maskedPan!.split("******");

    return Center(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.transparent,
        body: Center(
          child: Wrap(children: [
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(S.of(context).mask_card_title,
                      style: textLarge.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary)),
                  SizedBox(
                    height: minHeight * 2,
                  ),
                  Text(S.of(context).mask_card_detail,
                      style: textBody.copyWith(
                          color: Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary ??
                              Theme.of(context).colorScheme.primary)),
                  SizedBox(
                    height: minHeight * 2,
                  ),
                  Row(
                    children: [
                      Text(cardAry[0],
                          style: textSemiLarge.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary)),
                      Flexible(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: TextField(
                            showCursor: true,
                            textInputAction: TextInputAction.done,
                            textAlign: TextAlign.center,
                            maxLength: 6,
                            autofocus: true,
                            keyboardType: TextInputType
                                .number, // Platform.isIOS ? const TextInputType.numberWithOptions( signed: true, decimal: true) : TextInputType.number
                            cursorColor: Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary ??
                                Theme.of(context).colorScheme.primary,
                            style: textSemiLarge.copyWith(
                                fontWeight: FontWeight.bold,
                                letterSpacing: 8,
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary),
                            autofillHints: const [AutofillHints.oneTimeCode],
                            decoration: InputDecoration(
                              counterStyle: textSmall.copyWith(
                                  color: Theme.of(context)
                                          .extension<CustomThemes>()
                                          ?.textPrimary ??
                                      Theme.of(context).colorScheme.primary),
                              hintText: '6 digits number',
                              hintStyle: textBody.copyWith(
                                  letterSpacing: 0,
                                  color: AppColor.gray,
                                  fontWeight: FontWeight.normal),
                            ),
                            onChanged: (String value) {
                              setState(() {
                                if (value.length == 6) {
                                  verificationCode = value;
                                  AppHelper.hideKeyboard(context);
                                } else {
                                  verificationCode = '';
                                }
                              });
                            },
                          ),
                        ),
                      ),
                      Text(cardAry[1],
                          style: textSemiLarge.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context)
                                      .extension<CustomThemes>()
                                      ?.textPrimary ??
                                  Theme.of(context).colorScheme.primary)),
                    ],
                  ),
                  SizedBox(
                    height: minHeight * 2,
                  ),
                  if (errorMsg.isNotEmpty)
                    Wrap(
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                            errorMsg,
                            style: textMedium.copyWith(color: Colors.red),
                          ),
                        ),
                        SizedBox(
                          height: minHeight * 2,
                        ),
                      ],
                    ),
                  Row(
                    children: [
                      Expanded(
                        child: MiniButton(
                          onPressed: () async {
                            AppHelper.hideKeyboard(context);
                            Navigator.of(context).pop();
                          },
                          text: S.of(context).cancel,
                          isDefault: false,
                        ),
                      ),
                      Expanded(
                        child: MiniButton(
                          onPressed: verificationCode.length != 6
                              ? null
                              : () {
                                  AppHelper.hideKeyboard(context);
                                  String cardValue =
                                      '${cardAry[0]}$verificationCode${cardAry[1]}';
                                  if (cardValue == widget.cardPanNumber) {
                                    Navigator.of(context).pop();
                                    widget.callback.onPanSubmit(widget.data);
                                  } else {
                                    errorCount++;
                                    if (errorCount <= 3) {
                                      ref
                                              .read(errorMsgProvider.notifier)
                                              .state =
                                          "Invalid Missing Numbers. Try again";
                                    } else {
                                      ref
                                          .read(errorMsgProvider.notifier)
                                          .state = "";
                                      showCustomSnackBar(context,
                                          "Provided invalid value. Please try again.");
                                      Navigator.of(context).pop();
                                    }
                                  }
                                },
                          text: S.of(context).submit,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: minHeight,
                  )
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

abstract class CardPannCheckCallback {
  void onPanSubmit(AvailableCardData item);
}
