/*
 * Created on Wed Nov 20 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/res/widget/common_widget.dart';

class QrPayLoadDOM {
  String? merchantName;
  String? merchantCity;
  String? merchantTerminalId;
  String? merchantId;
  String? merchantQrId;
  double? merchantAmount;
  String? currencyCode;
  String? merchantVisaPan;
  String? merchantMasterPan;
  String? merchantUniPayPan;
  String? merchantUniBanglaQRPan;
  String? merchantAddress;
  String? assignedId;

  String? amount;
  String? selectedMerchantPan;
  String? selectedCardMaskPan;
  String? selectedCardClientId;
  String? selectedCardType;
  String? qrPayLoad;

  bool isOnUs;

  // QR 62 Sub Tags Values
  String? ex2;
  List<NameValuePairModel>? ex2TagsArray;
  List<String>? allowedCard = [];

  //this varibale assing after QR EMI Enable check and card Selection and and Card PIN required
  bool? isEmi;
  String? emiTenor;
  String? emiInterestRate;
  String? emiInstallmentAmount;
  String? cardPIN;
  String? maskedCardNo;

  QrPayLoadDOM({
    this.merchantName,
    this.merchantCity,
    this.merchantTerminalId,
    this.merchantId,
    this.merchantQrId,
    this.merchantAmount,
    this.currencyCode,
    this.merchantVisaPan,
    this.merchantMasterPan,
    this.merchantUniPayPan,
    this.merchantUniBanglaQRPan,
    this.merchantAddress,
    this.assignedId,
    this.amount,
    this.selectedMerchantPan,
    this.selectedCardMaskPan,
    this.selectedCardClientId,
    this.selectedCardType,
    this.qrPayLoad,
    required this.isOnUs,
    this.ex2,
    this.ex2TagsArray,
    this.allowedCard,
    this.isEmi,
    this.emiTenor,
    this.emiInterestRate,
    this.emiInstallmentAmount,
    this.cardPIN,
    this.maskedCardNo
  });

  // // Example for manual serialization (Optional based on your need)
  // factory QrPayLoadDOM.fromJson(Map<String, dynamic> json) {
  //   return QrPayLoadDOM(
  //     merchantName: json['merchantName'],
  //     merchantCity: json['merchantCity'],
  //     merchantTerminalId: json['merchantTerminalId'],
  //     merchantId: json['merchantId'],
  //     merchantQrId: json['merchantQrId'],
  //     merchantAmount: json['merchantAmount'],
  //     currencyCode: json['currencyCode'],
  //     merchantVisaPan: json['merchantVisaPan'],
  //     merchantMasterPan: json['merchantMasterPan'],
  //     merchantUniPayPan: json['merchantUniPayPan'],
  //     merchantUniBanglaQRPan: json['merchantUniBanglaQRPan'],
  //     merchantAddress: json['merchantAddress'],
  //     assignedId: json['assignedId'],
  //     amount: json['amount'],
  //     selectedMerchantPan: json['selectedMerchantPan'],
  //     selectedCardMaskPan: json['selectedCardMaskPan'],
  //     selectedCardClientId: json['selectedCardClientId'],
  //     selectedCardType: json['selectedCardType'],
  //     qrPayLoad: json['qrPayLoad'],
  //     isOnUs: json['isOnUs'] ?? false,
  //     ex2: json['ex2'],
  //     // ex2TagsArray: (json['ex2TagsArray'] as List?)
  //     //     ?.map((e) => NameValuePairModel.fromJson(e))
  //     //     .toList(),
  //     allowedCard: (json['allowedCard'] as List?)?.map((e) => e.toString()).toList(),
  //   );
  // }

  // Map<String, dynamic> toJson() {
  //   return {
  //     'merchantName': merchantName,
  //     'merchantCity': merchantCity,
  //     'merchantTerminalId': merchantTerminalId,
  //     'merchantId': merchantId,
  //     'merchantQrId': merchantQrId,
  //     'merchantAmount': merchantAmount,
  //     'currencyCode': currencyCode,
  //     'merchantVisaPan': merchantVisaPan,
  //     'merchantMasterPan': merchantMasterPan,
  //     'merchantUniPayPan': merchantUniPayPan,
  //     'merchantUniBanglaQRPan': merchantUniBanglaQRPan,
  //     'merchantAddress': merchantAddress,
  //     'assignedId': assignedId,
  //     'amount': amount,
  //     'selectedMerchantPan': selectedMerchantPan,
  //     'selectedCardMaskPan': selectedCardMaskPan,
  //     'selectedCardClientId': selectedCardClientId,
  //     'selectedCardType': selectedCardType,
  //     'qrPayLoad': qrPayLoad,
  //     'isOnUs': isOnUs,
  //     'ex2': ex2,
  //     //'ex2TagsArray': ex2TagsArray?.map((e) => e.toJson()).toList(),
  //     'allowedCard': allowedCard,
  //   };
  // }
}
