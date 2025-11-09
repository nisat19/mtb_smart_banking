/*
 * Created on Wed Oct 09 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mtb_smart_banking/generated/l10n.dart';
import 'package:mtb_smart_banking/res/string/text_styles.dart';
import 'package:mtb_smart_banking/res/util/app_helper.dart';
import 'package:mtb_smart_banking/res/util/connection_status.dart';
import 'package:mtb_smart_banking/res/widget/button_primary.dart';
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/res/widget/form_field_style.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payload_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/models/qr_payload_parse_dom.dart';
import 'package:mtb_smart_banking/views/qr_payment/viewmodels/qr_payment_viewmodel.dart';
import 'package:mtb_smart_banking/views/theme/provider/theme_constant.dart';
import 'package:qr_code_dart_scan/qr_code_dart_scan.dart';
// import 'package:qr_code_scanner/qr_code_scanner.dart';

class ScanToPayScreen extends ConsumerStatefulWidget {
  const ScanToPayScreen({super.key});

  @override
  ConsumerState<ScanToPayScreen> createState() => _ScanToPayScreenState();
}

class _ScanToPayScreenState extends ConsumerState<ScanToPayScreen> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  // QRViewController? controller;
  bool isProcessing = false; // Flag to prevent multiple processes
  QrPayLoadDOM qrpayloaddom = QrPayLoadDOM(isOnUs: false);

  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  // @override
  // void reassemble() {
  //   super.reassemble();
  //   if (Platform.isAndroid) {
  //     controller!.pauseCamera();
  //   } else if (Platform.isIOS) {
  //     controller!.resumeCamera();
  //   }
  // }

  // @override
  // void dispose() {
  //   controller?.dispose();
  //   super.dispose();
  // }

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
        backgroundColor: Colors.white,
        body: Column(
          children: [
            extendedAppbar(context, 'Scan QR Code', true),
            Expanded(
              child: Column(
                children: <Widget>[
                  Expanded(
                    child: Stack(
                      children: [
                        Container(
                          height: double.infinity,
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            color: Color.fromARGB(150, 0, 0, 0),

                            // Optional rounded corners
                          ),
                          // child: QRView(
                          //   key: qrKey,
                          //   onQRViewCreated: _onQRViewCreated,
                          // ),
                          child: QRCodeDartScanView(
                            scanInvertedQRCode: true,
                            onCapture: (value) {
                              if (!isProcessing) {
                                // Set the flag to true to avoid multiple triggers
                                isProcessing = true;
                                generateQRModelAPI(value.text);
                                qrpayloaddom.qrPayLoad = value.text;
                              }
                            },
                          ),
                        ),
                        Center(
                          child: Container(
                            width: MediaQuery.of(context).size.width *
                                0.7, // Width of the frame
                            height: MediaQuery.of(context).size.width *
                                0.7, // Height of the frame
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              border: Border.all(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary, // Frame color
                                width: 2.0, // Frame thickness
                              ),
                              borderRadius: BorderRadius.circular(
                                  4.0), // Optional rounded corners
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        // MiniButton(
                        //     text: 'Scan QR From Gallery',
                        //     onPressed: () async {
                        //       final pickedFile = await ImagePicker()
                        //           .pickImage(source: ImageSource.gallery);
                        //       if (pickedFile != null) {
                        //         final inputImage =
                        //             InputImage.fromFilePath(pickedFile.path);
                        //         final barcodeScanner = BarcodeScanner();

                        //         try {
                        //           final barcodes = await barcodeScanner
                        //               .processImage(inputImage);
                        //           if (barcodes.firstOrNull?.rawValue != null) {
                        //             generateQRModelAPI(
                        //                 barcodes.firstOrNull?.rawValue ?? '');
                        //           } else {
                        //             showCustomSnackBar(
                        //                 context, 'No QR Code Found');
                        //           }
                        //         } finally {
                        //           barcodeScanner.close();
                        //         }
                        //       } else {
                        //         showCustomSnackBar(
                        //             context, 'No QR Image Selected');
                        //       }
                        //     }),
                        // SizedBox(height: minHeight),
                        Row(
                          children: [
                            imageView('assets/png/qr_payment/bangla_qr.png'),
                            imageView('assets/png/qr_payment/master_card.png'),
                            imageView('assets/png/qr_payment/takapay.png'),
                            imageView('assets/png/qr_payment/unipay.png'),
                            imageView('assets/png/qr_payment/visa.png'),
                          ],
                        ),
                        SizedBox(height: minHeight),
                        Text(
                          'Scan the QR code displayed at the merchant counter',
                          style: textSmall.copyWith(
                              fontSize: 12, color: Colors.black),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget imageView(String imagePath) {
    return Expanded(
      flex: 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Image.asset(imagePath, height: 72),
      ),
    );
  }

  // void _onQRViewCreated(QRViewController controller) {
  //   this.controller = controller;
  //   controller.scannedDataStream.listen((scanData) {
  //     if (!isProcessing) {
  //       isProcessing = true; // Set the flag to true to avoid multiple triggers
  //       // Parse QR Code to Tag Value
  //       generateQRModelAPI(scanData.code ?? '');
  //       qrpayloaddom.qrPayLoad = scanData.code ?? '';
  //     }
  //   });
  // }

  //Parse QR Payload and Generate QR Payment Object from API
  void generateQRModelAPI(String qrPayload) async {
    // controller?.pauseCamera();
    late OverlayEntry loader = AppHelper.overlayLoader(context);
    bool connectionStatus =
        await ConnectionStatusSingleton.getInstance().checkConnection();
    if (!connectionStatus) {
      if (context.mounted) {
        showCustomSnackBar(context, S.of(context).no_internet);
      }
      return;
    }
    if (context.mounted) AppHelper.showLoader(context, loader);

    QrPayloadParseResDom response =
        await ref.read(qrPayloadDomProvider(qrPayload).future);

    AppHelper.hideLoader(loader);

    if (response.globalResponse!.isValid! && response.data != null) {
      response.data!.qrPayload = qrPayload;
      //Navigate to payment card selection page
      Navigator.of(context)
          .pushNamed('/QrPaymentCardScreent', arguments: response.data!)
          .then((_) {
        // Resume scanning when returning to this page
        // controller?.resumeCamera();
        isProcessing = false;
      });
    } else {
      if (context.mounted) {
        AppHelper.handleExecutionFailed(context, response.globalResponse);
      }
    }
  }

// Form QR Payment Object From Qr Code by Arifur Rahaman on 26/11/2024
  void generateQRModel(Map<String, String> qrDataMap) {
    // Stop the camera after processing
    // controller?.pauseCamera();
    if (qrDataMap.containsKey('27')) {
      String value = qrDataMap['27']!;

      if (value.contains('A00000000410100106')) {
        String pattern = r'^A00000000410100106(\d{6})?$'; // Regular expression
        RegExp regex = RegExp(pattern);
        Match? match = regex.firstMatch(value);

        qrpayloaddom.assignedId = match?.group(1) ?? '';
      } else {
        qrpayloaddom.assignedId = '';
      }
    } else {
      qrpayloaddom.assignedId = '';
    }
    //Check Which Card Acceptable for Payment
    List<String> allowedCardList = <String>[];

    //Visa Card Check tag 02
    if (qrDataMap.containsKey('02')) {
      allowedCardList.add('Visa');
      qrpayloaddom.merchantVisaPan = qrDataMap['02'];
      if (qrpayloaddom.merchantVisaPan!.length >= 6 &&
          qrpayloaddom.merchantVisaPan!.substring(0, 6) == '473870') {
        qrpayloaddom.isOnUs = true;
      }
    }

    //Master Card Check tag 04
    if (qrDataMap.containsKey('04')) {
      allowedCardList.add('Master');
      qrpayloaddom.merchantMasterPan = qrDataMap['04'];
      if (qrpayloaddom.merchantMasterPan!.length >= 6 &&
          qrpayloaddom.merchantMasterPan!.substring(0, 6) == '511629') {
        qrpayloaddom.isOnUs = true;
      }
    }

    //UniPay Card Check tag 15
    if (qrDataMap.containsKey('15')) {
      allowedCardList.add('UniPay');
      qrpayloaddom.merchantUniPayPan = qrDataMap['15'];
      if (qrpayloaddom.merchantMasterPan!.length >= 8 &&
          qrpayloaddom.merchantMasterPan!.substring(0, 8) == '36490050') {
        qrpayloaddom.isOnUs = true;
      }
    }

    //Bangla QR Enable Check tag 26 meta data option data

    if (qrDataMap.containsKey('26')) {
      allowedCardList.add('BanglaQR');
      qrpayloaddom.merchantUniBanglaQRPan =
          parseEmvCoQr(qrDataMap['26']!)['03'];
    }
    qrpayloaddom.allowedCard = allowedCardList;

    //Merchant name tag 59
    if (qrDataMap.containsKey('59')) {
      qrpayloaddom.merchantName = qrDataMap['59'];
    }

    //Merchant Amount tag 54
    if (qrDataMap.containsKey('54')) {
      qrpayloaddom.amount = qrDataMap['54'];
    }

    //Merchant City tag 60
    if (qrDataMap.containsKey('60')) {
      qrpayloaddom.merchantCity = qrDataMap['60'];
    }

    //Merchant Currency Tag 53
    if (qrDataMap.containsKey('53')) {
      qrpayloaddom.currencyCode = qrDataMap['53'];
    }

    //Merchant Optional Data tag 62, it has 12 sub tag
    if (qrDataMap.containsKey('62')) {
      final Map<String, String> optional62TagVal =
          parseEmvCoQr(qrDataMap['62']!);
      String ex2 = '';
      List<NameValuePairModel>? ex2TagsArray = [];
      //Biller Number
      if (optional62TagVal.containsKey('01')) {
        ex2 += '##01:${optional62TagVal['01']}';
        qrpayloaddom.merchantQrId = optional62TagVal['01'];
        ex2TagsArray.add(NameValuePairModel(
            name: '01:Bill Number', value: optional62TagVal['01']!));
      }
      //Mobile Number
      if (optional62TagVal.containsKey('02')) {
        ex2 += '##02:${optional62TagVal['02']}';
        ex2TagsArray.add(NameValuePairModel(
            name: '02:Mobile Number', value: optional62TagVal['02']!));
      }

      //Store ID
      if (optional62TagVal.containsKey('03')) {
        ex2 += '##03:${optional62TagVal['03']}';
        qrpayloaddom.merchantId =
            '${qrpayloaddom.merchantUniPayPan ?? 'NA'},${optional62TagVal['03']}';
        ex2TagsArray.add(NameValuePairModel(
            name: '03:Store Id', value: optional62TagVal['03']!));
      } else {
        qrpayloaddom.merchantId = '${qrpayloaddom.merchantUniPayPan},';
      }
      //Loyality Number
      if (optional62TagVal.containsKey('04')) {
        ex2 += '##04:${optional62TagVal['04']}';
        ex2TagsArray.add(NameValuePairModel(
            name: '04:Loyalty Number', value: optional62TagVal['04']!));
      }
      //Refference ID
      if (optional62TagVal.containsKey('05')) {
        ex2 += '##05:${optional62TagVal['05']}';
        ex2TagsArray.add(NameValuePairModel(
            name: '05:Reference Id', value: optional62TagVal['05']!));
      }
      //Consumer ID
      if (optional62TagVal.containsKey('06')) {
        ex2 += '##06:${optional62TagVal['06']}';
        ex2TagsArray.add(NameValuePairModel(
            name: '06:Consumer Id', value: optional62TagVal['06']!));
      }
      //Terminal ID
      if (optional62TagVal.containsKey('07')) {
        ex2 += '##07:${optional62TagVal['07']}';
        qrpayloaddom.merchantTerminalId = optional62TagVal['07'];
        ex2TagsArray.add(NameValuePairModel(
            name: '07:Terminal Id', value: optional62TagVal['07']!));
      }
      //Purpose
      if (optional62TagVal.containsKey('08')) {
        ex2 += '##08:${optional62TagVal['08']}';
        ex2TagsArray.add(NameValuePairModel(
            name: '08:Purpose', value: optional62TagVal['08']!));
      }

      //Additional Customer Data
      if (optional62TagVal.containsKey('09')) {
        ex2 += '##09:${optional62TagVal['09']}';
        ex2TagsArray.add(NameValuePairModel(
            name: '09:Additional Consumer Data',
            value: optional62TagVal['09']!));
      }
      qrpayloaddom.ex2 = ex2;
      qrpayloaddom.ex2TagsArray = ex2TagsArray;
    }

    //QR Merchant Address Logic Stat Here
    String merchantAddress = '';
    if (qrDataMap.containsKey('52')) {
      merchantAddress += 'MCC=${qrDataMap['52']}';
    } else {
      merchantAddress += 'MCC=';
    }
    if (qrDataMap.containsKey('59')) {
      merchantAddress += ';TN=${qrDataMap['59']}';
      merchantAddress += ';RN=${qrDataMap['59']};';
    } else {
      merchantAddress += ';TN=;RN=';
    }
    if (qrDataMap.containsKey('60')) {
      merchantAddress += ';CITY=${qrDataMap['60']}';
    } else {
      merchantAddress += ';CITY=';
    }
    if (qrDataMap.containsKey('58')) {
      merchantAddress += ';TC=${qrDataMap['58']}';
    } else {
      merchantAddress += ';TC=';
    }
    if (qrDataMap.containsKey('53')) {
      merchantAddress += ';CC=${qrDataMap['53']}';
    } else {
      merchantAddress += ';CC=';
    }
    if (qrDataMap.containsKey('15')) {
      merchantAddress += ';EX1=${qrDataMap['15']}';
    } else {
      merchantAddress += ';EX1=';
    }
    //Add EX2 variable to merchant address
    merchantAddress += qrpayloaddom.ex2 ?? '';

    //Generate EX3 variable from tag 26 metadata
    if (qrDataMap.containsKey('26')) {
      String ex3 = '';
      //Tag 26 is Meta Deta And Optional
      Map<String, String> tag26MetaData = parseEmvCoQr(qrDataMap['26']!);
      if (tag26MetaData.containsKey('00')) {
        ex3 += '##00:${tag26MetaData['00']}';
      }
      if (tag26MetaData.containsKey('01')) {
        ex3 += '##01:${tag26MetaData['01']}';
      }
      if (tag26MetaData.containsKey('02')) {
        ex3 += '##02:${tag26MetaData['02']}';
      }
      if (tag26MetaData.containsKey('03')) {
        ex3 += '##03:${tag26MetaData['03']}';
      }

      merchantAddress += ';EX3=$ex3';
    }
    qrpayloaddom.merchantAddress = merchantAddress;

    //Navigate to payment card selection page
    Navigator.of(context)
        .pushNamed('/QrPaymentCardScreent', arguments: qrpayloaddom)
        .then((_) {
      // Resume scanning when returning to this page
      // controller?.resumeCamera();
      isProcessing = false;
    });
  }

  Map<String, String> parseEmvCoQr(String qrData) {
    Map<String, String> parsedData = {};
    int index = 0;

    while (index < qrData.length) {
      // Extract tag (2 characters)
      String tag = qrData.substring(index, index + 2);
      index += 2;

      // Extract length (2 characters)
      int length = int.parse(qrData.substring(index, index + 2));
      index += 2;

      // Extract value (length-defined)
      String value = qrData.substring(index, index + length);
      index += length;

      // Add to the result map
      parsedData[tag] = value;
    }

    return parsedData;
  }
}
