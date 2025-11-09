/*
 * Created on Thu Nov 28 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

//Request
import 'package:mtb_smart_banking/res/widget/common_widget.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class QrPayloadParseReqDom {
  GlobalRequest? globalRequest;
  QrPayloadParseReqData? data;

  QrPayloadParseReqDom({this.globalRequest, this.data});

  QrPayloadParseReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? QrPayloadParseReqData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class QrPayloadParseReqData {
  String? payload;

  QrPayloadParseReqData({this.payload});

  QrPayloadParseReqData.fromJson(Map<String, dynamic> json) {
    payload = json['Payload'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['Payload'] = payload;
    return data;
  }
}

//Response
class QrPayloadParseResDom {
  GlobalResponse? globalResponse;
  QrPayloadParseResData? data;

  QrPayloadParseResDom({this.globalResponse, this.data});

  QrPayloadParseResDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? QrPayloadParseResData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class QrPayloadParseResData {
  String? merchantName;
  String? merchantCity;
  String? terminalId;
  String? merchantId;
  String? merchantQrId;
  String? merchantAmount;
  String? currencyCode;
  String? visaPAN;
  String? masterCardPAN;
  String? unionPayPAN;
  String? banglaQrPAN;
  String? merchantAddress;
  String? assignId;
  String? ext2;
  bool? isOnUs;
  List<QRCards>? cards;
  List<Ext2TagValue>? ext2TagValue;

  //this varibale assing after QR EMI Enable check and card Selection and and Card PIN required
  bool? isEmi;
  String? emiTenor;
  String? emiInterestRate;
  String? emiInstallmentAmount;
  String? cardPIN;
  String? maskedCardNo;

  String? selectedMerchantPan;
  String? selectedCardMaskPan;
  String? selectedCardClientId;
  String? selectedCardType;
  String? qrPayload;

  QrPayloadParseResData(
      {this.merchantName,
      this.merchantCity,
      this.terminalId,
      this.merchantId,
      this.merchantQrId,
      this.merchantAmount,
      this.currencyCode,
      this.visaPAN,
      this.masterCardPAN,
      this.unionPayPAN,
      this.banglaQrPAN,
      this.merchantAddress,
      this.assignId,
      this.ext2,
      this.isOnUs,
      this.cards,
      this.ext2TagValue});

  QrPayloadParseResData.fromJson(Map<String, dynamic> json) {
    merchantName = json['MerchantName'];
    merchantCity = json['MerchantCity'];
    terminalId = json['TerminalId'];
    merchantId = json['MerchantId'];
    merchantQrId = json['MerchantQrId'];
    merchantAmount = json['MerchantAmount'];
    currencyCode = json['CurrencyCode'];
    visaPAN = json['VisaPAN'];
    masterCardPAN = json['MasterCardPAN'];
    unionPayPAN = json['UnionPayPAN'];
    banglaQrPAN = json['BanglaQrPAN'];
    merchantAddress = json['MerchantAddress'];
    assignId = json['AssignId'];
    ext2 = json['Ext2'];
    isOnUs = json['IsOnUs'];
    if (json['Cards'] != null) {
      cards = <QRCards>[];
      json['Cards'].forEach((v) {
        cards!.add(new QRCards.fromJson(v));
      });
    }
    if (json['Ext2TagValue'] != null) {
      ext2TagValue = <Ext2TagValue>[];
      json['Ext2TagValue'].forEach((v) {
        ext2TagValue!.add(new Ext2TagValue.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['MerchantName'] = merchantName;
    data['MerchantCity'] = merchantCity;
    data['TerminalId'] = terminalId;
    data['MerchantId'] = merchantId;
    data['MerchantQrId'] = merchantQrId;
    data['MerchantAmount'] = merchantAmount;
    data['CurrencyCode'] = currencyCode;
    data['VisaPAN'] = visaPAN;
    data['MasterCardPAN'] = masterCardPAN;
    data['UnionPayPAN'] = unionPayPAN;
    data['BanglaQrPAN'] = banglaQrPAN;
    data['MerchantAddress'] = merchantAddress;
    data['AssignId'] = assignId;
    data['Ext2'] = ext2;
    data['IsOnUs'] = isOnUs;
    if (cards != null) {
      data['Cards'] = cards!.map((v) => v.toJson()).toList();
    }
    if (ext2TagValue != null) {
      data['Ext2TagValue'] = ext2TagValue!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Ext2TagValue {
  String? keyName;
  String? keyValue;

  Ext2TagValue({this.keyName, this.keyValue});

  Ext2TagValue.fromJson(Map<String, dynamic> json) {
    keyName = json['KeyName'];
    keyValue = json['KeyValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['KeyName'] = keyName;
    data['KeyValue'] = keyValue;
    return data;
  }
}

class QRCards {
  String? accountNumber;
  String? accountName;
  String? accountStatus;
  String? currentBalance;
  String? availableBalance;
  String? accountCurrency;
  String? accountType;
  String? accountModule;
  String? accountTypeCode;
  String? accountTypeSubCode;
  String? joitOrOwn;
  String? cardType;
  String? customerCode;
  String? cardAccountNum;
  String? maskedCard;
  String? statusFO;
  String? statusBO;
  String? productBin;
  String? accountOpenDate;
  String? cardVendor;

  QRCards(
      {this.accountNumber,
      this.accountName,
      this.accountStatus,
      this.currentBalance,
      this.availableBalance,
      this.accountCurrency,
      this.accountType,
      this.accountModule,
      this.accountTypeCode,
      this.accountTypeSubCode,
      this.joitOrOwn,
      this.cardType,
      this.customerCode,
      this.cardAccountNum,
      this.maskedCard,
      this.statusFO,
      this.statusBO,
      this.productBin,
      this.accountOpenDate,
      this.cardVendor});

  QRCards.fromJson(Map<String, dynamic> json) {
    accountNumber = json['AccountNumber'];
    accountName = json['AccountName'];
    accountStatus = json['AccountStatus'];
    currentBalance = json['CurrentBalance'];
    availableBalance = json['AvailableBalance'];
    accountCurrency = json['AccountCurrency'];
    accountType = json['AccountType'];
    accountModule = json['AccountModule'];
    accountTypeCode = json['AccountTypeCode'];
    accountTypeSubCode = json['AccountTypeSubCode'];
    joitOrOwn = json['JoitOrOwn'];
    cardType = json['CardType'];
    customerCode = json['CustomerCode'];
    cardAccountNum = json['CardAccountNum'];
    maskedCard = json['MaskedCard'];
    statusFO = json['StatusFO'];
    statusBO = json['StatusBO'];
    productBin = json['ProductBin'];
    accountOpenDate = json['AccountOpenDate'];
    cardVendor = json['CardVendor'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['AccountNumber'] = accountNumber;
    data['AccountName'] = accountName;
    data['AccountStatus'] = accountStatus;
    data['CurrentBalance'] = currentBalance;
    data['AvailableBalance'] = availableBalance;
    data['AccountCurrency'] = accountCurrency;
    data['AccountType'] = accountType;
    data['AccountModule'] = accountModule;
    data['AccountTypeCode'] = accountTypeCode;
    data['AccountTypeSubCode'] = accountTypeSubCode;
    data['JoitOrOwn'] = joitOrOwn;
    data['CardType'] = cardType;
    data['CustomerCode'] = customerCode;
    data['CardAccountNum'] = cardAccountNum;
    data['MaskedCard'] = maskedCard;
    data['StatusFO'] = statusFO;
    data['StatusBO'] = statusBO;
    data['ProductBin'] = productBin;
    data['AccountOpenDate'] = accountOpenDate;
    data['CardVendor'] = cardVendor;
    return data;
  }
}
