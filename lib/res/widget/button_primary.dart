import 'package:flutter/material.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';

class CustomButton extends StatelessWidget {
  CustomButton(
      {super.key,
      required this.text,
      this.onPressed,
      this.isDefault = true,
      this.color,
      this.icon});

  String text;
  VoidCallback? onPressed;
  bool isDefault = true;
  Color? color;
  IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: onPressed == null
          ? BoxDecoration(
              color:
                  Theme.of(context).extension<CustomThemes>()?.buttonDisable ??
                      Colors.grey)
          : BoxDecoration(
              gradient: (isDefault)
                  ? LinearGradient(colors: [
                      Theme.of(context)
                              .extension<CustomThemes>()
                              ?.buttonPrimary ??
                          Theme.of(context).colorScheme.primary,
                      Theme.of(context)
                              .extension<CustomThemes>()
                              ?.buttonSecondary ??
                          Theme.of(context).colorScheme.primary
                    ])
                  : LinearGradient(colors: [
                      Theme.of(context)
                              .extension<CustomThemes>()
                              ?.buttonDisable ??
                          Theme.of(context).colorScheme.primary,
                      Theme.of(context)
                              .extension<CustomThemes>()
                              ?.buttonDisable ??
                          Theme.of(context).colorScheme.primary
                    ]),
              borderRadius: BorderRadius.circular(0),
            ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),
            ),
            elevation: 0),
        child: Wrap(
          children: [
            Container(
              constraints: const BoxConstraints(
                  minWidth: double.infinity, minHeight: 60.0),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  if (icon != null)
                    Icon(
                      icon,
                      color: onPressed == null
                          ? Colors.grey
                          : (!isDefault)
                              ? Theme.of(context)
                                  .extension<CustomThemes>()
                                  ?.textPrimary
                              : Colors.white,
                      size: 24.0,
                    ),
                  Expanded(
                    child: Text(
                      text,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: onPressed == null
                            ? Colors.grey
                            : (!isDefault)
                                ? Theme.of(context)
                                    .extension<CustomThemes>()
                                    ?.textPrimary
                                : Colors.white,
                      ),
                      textAlign: TextAlign.center,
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
}

class MiniButton extends StatelessWidget {
  MiniButton(
      {super.key,
      required this.text,
      this.onPressed,
      this.isDefault,
      this.color,
      this.icon,
      this.padding = 8.0,
      this.radius = 8,
      this.fontSize = 16.0,
      this.height = 40});

  String text;
  VoidCallback? onPressed;
  bool? isDefault;
  Color? color;
  IconData? icon;
  double? padding;
  double? radius;
  double? fontSize;
  double? height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(padding!),
      child: Container(
        decoration: onPressed == null
            ? BoxDecoration(
                color: Theme.of(context)
                        .extension<CustomThemes>()
                        ?.buttonDisable ??
                    Colors.grey,
                borderRadius: BorderRadius.circular(radius!))
            : BoxDecoration(
                gradient: (isDefault != null && isDefault!) || isDefault == null
                    ? LinearGradient(colors: [
                        Theme.of(context)
                                .extension<CustomThemes>()
                                ?.buttonPrimary ??
                            Theme.of(context).colorScheme.primary,
                        Theme.of(context)
                                .extension<CustomThemes>()
                                ?.buttonSecondary ??
                            Theme.of(context).colorScheme.primary
                      ])
                    : LinearGradient(colors: [
                        Theme.of(context)
                                .extension<CustomThemes>()
                                ?.buttonDisable ??
                            Theme.of(context).colorScheme.primary,
                        Theme.of(context)
                                .extension<CustomThemes>()
                                ?.buttonDisable ??
                            Theme.of(context).colorScheme.primary
                      ]),
                borderRadius: BorderRadius.circular(radius!),
              ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius!),
              ),
              padding: EdgeInsets.zero,
              elevation: 0),
          child: Container(
            constraints: const BoxConstraints(minWidth: 150.0, minHeight: 48.0),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (icon != null)
                  Icon(
                    icon,
                    color: onPressed == null
                        ? Colors.grey
                        : (isDefault != null && !isDefault!)
                            ? Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary
                            : Colors.white,
                    size: 24.0,
                  ),
                Text(
                  text,
                  style: textBodyBold.copyWith(
                    fontSize: fontSize,
                    color: onPressed == null
                        ? Colors.grey
                        : (isDefault != null && !isDefault!)
                            ? Theme.of(context)
                                .extension<CustomThemes>()
                                ?.textPrimary
                            : Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//Icon Button
// ignore: must_be_immutable
class IconMiniButton extends StatelessWidget {
  IconMiniButton(
      {super.key,
      this.onPressed,
      this.color,
      this.icon,
      this.padding = 8.0,
      this.radius = 0,
      this.height = 24,
      this.weight = 40});

  VoidCallback? onPressed;
  Color? color;
  IconData? icon;
  double? padding;
  double? radius;
  double? height;
  double? weight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(padding!),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Theme.of(context).colorScheme.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius!),
            ),
            padding: EdgeInsets.zero,
            elevation: 0),
        child: Container(
          constraints: const BoxConstraints(minWidth: 32.0, minHeight: 32.0),
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24.0,
            ),
          ),
        ),
      ),
    );
  }
}

class FlatTransferButton extends StatelessWidget {
  FlatTransferButton(
      {super.key,
      required this.text,
      this.onPressed,
      this.isEnable = false,
      this.color,
      required Text child});

  String text;
  VoidCallback? onPressed;
  bool isEnable = true;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(0),
      margin: const EdgeInsets.all(0),
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            backgroundColor: isEnable
                ? color ?? Theme.of(context).colorScheme.primary
                : Colors.grey,
            foregroundColor: isEnable ? Colors.white : Colors.blueGrey),
        child: Text(
          text,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
