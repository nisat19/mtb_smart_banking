import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:mtb_smart_banking/res/color/app_color.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/card_bill_payment/shared_variables/card_bill_payment_commons_variable.dart';
import 'package:mtb_smart_banking/views/school_fees/model/payment_result.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/res/util/size_config.dart';
import 'package:mtb_smart_banking/views/school_fees/school_fees_payment.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
/*
 * Updated by Arifur Rahaman
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

// ignore: must_be_immutable
class SchoolSuccessFailed extends ConsumerStatefulWidget {
  const SchoolSuccessFailed({super.key});

  @override
  ConsumerState<SchoolSuccessFailed> createState() =>
      _SchoolSuccessFailedState();
}

class _SchoolSuccessFailedState extends ConsumerState<SchoolSuccessFailed> {
  late PaymentResult paymentResult;
  final paymentBalance = StateProvider<String>((ref) => '0');
  final paymentSource = StateProvider<String>((ref) => '');
  ScreenshotController screenshotController = ScreenshotController();
  GlobalKey shareScreenGlobalKey = GlobalKey();

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      initializeData();
    });

    paymentResult = ref.read(feesPaymentResultState);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    final finalBalance = ref.watch(paymentBalance);
    final finalSource = ref.watch(paymentSource);

    return WillPopScope(
      onWillPop: () async {
        ref.read(cardPaymentCurrencyProvider.notifier).state = CurrencyType.BDT;
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/DashboardView',
          (Route<dynamic> route) => false,
        );
        return Future(() => false);
      },
      child: Screenshot(
        controller: screenshotController,
        child: Scaffold(
          backgroundColor:
              Theme.of(context).extension<CustomThemes>()?.backgroundColor ??
                  Colors.white,
          body: RepaintBoundary(
            key: shareScreenGlobalKey,
            child: SingleChildScrollView(
              child: Container(
                // decoration: const BoxDecoration(color: Colors.white),
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          SizedBox(height: minHeight * 2),
                          paymentResult.success!
                              ? SizedBox(
                                  width: 160,
                                  height: 160, // Set a height for the Stack
                                  child: Stack(
                                    clipBehavior: Clip
                                        .none, // Allows elements to overflow outside the bounds
                                    children: [
                                      // MTB logo in the center
                                      Align(
                                        alignment: Alignment.center,
                                        child: SvgPicture.asset(
                                          Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.appLogo ??
                                              'assets/svg/mtb_logo.svg',
                                          height:
                                              160.0, // Set a size for the logo
                                        ),
                                      ),
                                      // Lottie animation at the top right
                                      Positioned(
                                        top:
                                            -10, // Adjust as needed to position above
                                        right:
                                            -10, // Adjust as needed to position to the right
                                        child: Lottie.asset(
                                          'assets/json/${paymentResult.success! ? 'success_animation' : 'failed_animation'}.json',
                                          height:
                                              80.0, // Set size for the Lottie animation
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Lottie.asset(
                                  'assets/json/failed_animation.json',
                                  height:
                                      120.0, // Set size for the Lottie animation
                                ),
                          SizedBox(height: minHeight * 3),
                          Text(
                            paymentResult.title ?? "",
                            style: textBody.copyWith(
                                color: Theme.of(context)
                                        .extension<CustomThemes>()
                                        ?.textPrimary ??
                                    Theme.of(context).colorScheme.primary,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: minHeight),
                          if (paymentResult.subTitle != null &&
                              paymentResult.subTitle!.isNotEmpty)
                            Wrap(
                              children: [
                                SizedBox(
                                  height: minHeight,
                                ),
                                Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      paymentResult.subTitle!,
                                      textAlign: TextAlign.center,
                                    )),
                              ],
                            ),
                          if (paymentResult.success!)
                            Column(
                              children: [
                                SizedBox(
                                  height: minHeight * 2,
                                ),
                                // Image.asset(
                                //   'assets/png/mtb_plc_logo.png',
                                //   height: 48,
                                // ),
                                // SizedBox(
                                //   height: minHeight,
                                // ),
                                Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      S.of(context).green_banking_msg,
                                      textAlign: TextAlign.center,
                                      style: textSmall.copyWith(
                                          color: Theme.of(context)
                                                  .extension<CustomThemes>()
                                                  ?.primaryAltarColor ??
                                              Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                    )),
                              ],
                            ),
                          SizedBox(height: minHeight * 2),
                          Table(
                              border:
                                  TableBorder.all(color: AppColor.platinumGray),
                              children: [
                                TableRow(children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S.of(context).date,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                        Text(
                                          paymentResult.date ?? '',
                                          style: textBodyBold,
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (paymentResult.amount != null &&
                                      paymentResult.amount!.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            S.of(context).amount,
                                            style: textBody.copyWith(
                                                color: Theme.of(context)
                                                        .extension<
                                                            CustomThemes>()
                                                        ?.textPrimary ??
                                                    Theme.of(context)
                                                        .colorScheme
                                                        .primary),
                                          ),
                                          Text(
                                            AppHelper.getCurrencyFormatedText(
                                                double.parse(
                                                    paymentResult.amount!),
                                                ref
                                                    .read(
                                                        cardPaymentCurrencyProvider)
                                                    .name),
                                            style: textBodyBold,
                                          ),
                                        ],
                                      ),
                                    ),
                                ]),
                                TableRow(children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S.of(context).source,
                                          style: textBody.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                        Text(
                                          finalSource.isEmpty
                                              ? paymentResult.source ?? ""
                                              : finalSource,
                                          style: textBodyBold.copyWith(
                                              color: Theme.of(context)
                                                      .extension<CustomThemes>()
                                                      ?.textPrimary ??
                                                  Theme.of(context)
                                                      .colorScheme
                                                      .primary),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: paymentResult.success! &&
                                            paymentResult.balance != null &&
                                            paymentResult.balance!.isNotEmpty
                                        ? Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                S.of(context).balance,
                                                style: textBody.copyWith(
                                                    color: Theme.of(context)
                                                            .extension<
                                                                CustomThemes>()
                                                            ?.textPrimary ??
                                                        Theme.of(context)
                                                            .colorScheme
                                                            .primary),
                                              ),
                                              Text(
                                                finalBalance.contains("*")
                                                    ? finalBalance
                                                    : AppHelper.getCurrencyFormatedText(
                                                        double.parse(
                                                            finalBalance == "0"
                                                                ? paymentResult
                                                                        .balance ??
                                                                    "0"
                                                                : finalBalance),
                                                        ''),
                                                style: textBodyBold,
                                              ),
                                            ],
                                          )
                                        : Container(),
                                  ),
                                ])
                              ])
                        ],
                      ),
                    ),
                    if (paymentResult.remarks != null &&
                        paymentResult.remarks!.isNotEmpty)
                      Wrap(
                        children: [
                          SizedBox(
                            height: minHeight,
                          ),
                          Text(paymentResult.remarks!),
                        ],
                      ),
                    SizedBox(
                      height: minHeight,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              if (paymentResult.success!)
                                Expanded(
                                    child: MiniButton(
                                        text: S.of(context).share,
                                        isDefault: false,
                                        color: Colors.blueAccent,
                                        icon: Icons.share,
                                        onPressed: () async {
                                          ref
                                              .read(paymentSource.notifier)
                                              .state = "**** **** **** ****";
                                          ref
                                              .read(paymentBalance.notifier)
                                              .state = "*****.**";
                                          if (Platform.isAndroid) {
                                            screenshotController
                                                .capture(
                                                    delay: const Duration(
                                                        milliseconds: 10))
                                                .then((capturedImage) async {
                                              if (capturedImage != null) {
                                                //  _shareImage(capturedImage);
                                                final directory =
                                                    await getApplicationDocumentsDirectory();
                                                final imagePath = await File(
                                                        '${directory.path}/image.png')
                                                    .create();
                                                await imagePath.writeAsBytes(
                                                    capturedImage);
                                                Share.shareXFiles(
                                                    [XFile(imagePath.path)],
                                                    text: 'Payment Details');
                                              } else {
                                                showCustomSnackBar(
                                                    context,
                                                    S
                                                        .of(context)
                                                        .unablet_to_share);
                                              }
                                            }).catchError((onError) {
                                              showCustomSnackBar(
                                                  context,
                                                  S
                                                      .of(context)
                                                      .unablet_to_share);
                                            });
                                          } else {
                                            SchedulerBinding.instance
                                                .addPostFrameCallback((_) {
                                              _captureAndSharePng();
                                            });
                                          }
                                        })),
                              if (paymentResult.success! &&
                                  paymentResult.onInvoicePressed != null)
                                Expanded(
                                    child: MiniButton(
                                  text: paymentResult.buttonName == null
                                      ? S.of(context).download_invoice
                                      : paymentResult.buttonName!,
                                  isDefault: false,
                                  color: Colors.cyan,
                                  icon: Icons.download,
                                  onPressed: paymentResult.onInvoicePressed,
                                ))
                            ],
                          ),
                          SizedBox(height: minHeight * 2),
                          MiniButton(
                            onPressed: paymentResult.onHomePressed,
                            text: S.of(context).home,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  //Ios Image Share Logic
  Future<void> _captureAndSharePng() async {
    try {
      RenderRepaintBoundary boundary = shareScreenGlobalKey.currentContext
          ?.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      //print("Image Bytes : $pngBytes");

      AppHelper.shareImage(pngBytes);

      // Save the file locally
      /*final directory = (await getApplicationDocumentsDirectory()).path;
      print("Image directory : $directory");
      File imgFile = File('$directory/screenshot.png');
      imgFile.writeAsBytes(pngBytes);

      print("Image Path : ${imgFile.path}");

      // Share the image using share plugin
      // (Add share_plus dependency in pubspec.yaml)
      final result = await Share.shareXFiles([XFile(imgFile.path)],
          text: 'Transaction Details');

      if (result.status == ShareResultStatus.success) {
        print('Thank you for sharing the picture!');
      }*/
    } catch (e) {
      print("Share Problem ${e.toString()}");
    }
  }

  Future<dynamic> showCapturedWidget(
      BuildContext context, Uint8List capturedImage) {
    return showDialog(
      useSafeArea: false,
      context: context,
      builder: (context) => Scaffold(
        appBar: AppBar(
          title: const Text("Captured widget screenshot"),
        ),
      ),
    );
  }

  void initializeData() {
    // ref.read(paymentSource.notifier).state = "";
    // ref.read(paymentBalance.notifier).state = "0";
  }
}
