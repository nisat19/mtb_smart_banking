/*
 * Created on Tue Oct 08 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//Request DOM
class CardLimitRequest {
  GlobalRequest? globalRequest;
  CardLimitRequestData? data;

  CardLimitRequest({this.globalRequest, this.data});

  CardLimitRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CardLimitRequestData.fromJson(json['Data'])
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

class CardLimitRequestData {
  String? cardPAN;

  CardLimitRequestData({this.cardPAN});

  CardLimitRequestData.fromJson(Map<String, dynamic> json) {
    cardPAN = json['CardPAN'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['CardPAN'] = cardPAN;
    return data;
  }
}

//Response DOM
class CardLimitResponse {
  GlobalResponse? globalResponse;
  CardLimitResponseData? data;

  CardLimitResponse({this.globalResponse, this.data});

  CardLimitResponse.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? CardLimitResponseData.fromJson(json['Data'])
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

class CardLimitResponseData {
  CardLimitDetails? international;
  CardLimitDetails? pos;
  Contactless? contactless;

  CardLimitResponseData({this.international, this.pos, this.contactless});

  CardLimitResponseData.fromJson(Map<String, dynamic> json) {
    international = json['International'] != null
        ? CardLimitDetails.fromJson(json['International'])
        : null;
    pos = json['Pos'] != null ? CardLimitDetails.fromJson(json['Pos']) : null;
    contactless = json['Contactless'] != null
        ? Contactless.fromJson(json['Contactless'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (international != null) {
      data['International'] = international!.toJson();
    }
    if (pos != null) {
      data['Pos'] = pos!.toJson();
    }
    if (contactless != null) {
      data['Contactless'] = contactless!.toJson();
    }
    return data;
  }
}

class CardLimitDetails {
  String? transactionStatus;
  String? ecommerceStatus;
  String? contactlessStatus;
  String? dailyNoOfTxnCurrent;
  String? dailyNoOfTxnMax;
  String? dailyTxnAmountCurrent;
  String? dailyTxnAmountMax;
  String? perTxnAmountCurrent;
  String? perTxnAmountMax;
  String? note;
  String? tQCurrent;
  String? tQMax;
  String? globalForeignCurrencyStatus;

  CardLimitDetails(
      {this.transactionStatus,
      this.ecommerceStatus,
      this.contactlessStatus,
      this.dailyNoOfTxnCurrent,
      this.dailyNoOfTxnMax,
      this.dailyTxnAmountCurrent,
      this.dailyTxnAmountMax,
      this.perTxnAmountCurrent,
      this.perTxnAmountMax,
      this.note,
      this.tQCurrent,
      this.tQMax,
      this.globalForeignCurrencyStatus});

  CardLimitDetails.fromJson(Map<String, dynamic> json) {
    transactionStatus = json['TransactionStatus'];
    ecommerceStatus = json['EcommerceStatus'];
    contactlessStatus = json['ContactlessStatus'];
    dailyNoOfTxnCurrent = json['DailyNoOfTxnCurrent'];
    dailyNoOfTxnMax = json['DailyNoOfTxnMax'];
    dailyTxnAmountCurrent = json['DailyTxnAmountCurrent'];
    dailyTxnAmountMax = json['DailyTxnAmountMax'];
    perTxnAmountCurrent = json['PerTxnAmountCurrent'];
    perTxnAmountMax = json['PerTxnAmountMax'];
    note = json['Note'];
    tQCurrent = json['TQCurrent'];
    tQMax = json['TQMax'];
    globalForeignCurrencyStatus = json['GlobalForeignCurrencyStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['TransactionStatus'] = transactionStatus;
    data['EcommerceStatus'] = ecommerceStatus;
    data['ContactlessStatus'] = contactlessStatus;
    data['DailyNoOfTxnCurrent'] = dailyNoOfTxnCurrent;
    data['DailyNoOfTxnMax'] = dailyNoOfTxnMax;
    data['DailyTxnAmountCurrent'] = dailyTxnAmountCurrent;
    data['DailyTxnAmountMax'] = dailyTxnAmountMax;
    data['PerTxnAmountCurrent'] = perTxnAmountCurrent;
    data['PerTxnAmountMax'] = perTxnAmountMax;
    data['Note'] = note;
    data['TQCurrent'] = tQCurrent;
    data['TQMax'] = tQMax;
    data['GlobalForeignCurrencyStatus'] = globalForeignCurrencyStatus;
    return data;
  }
}

class Contactless {
  String? contactlessStatus;
  String? note;

  Contactless({this.contactlessStatus, this.note});

  Contactless.fromJson(Map<String, dynamic> json) {
    contactlessStatus = json['ContactlessStatus'];
    note = json['Note'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['ContactlessStatus'] = contactlessStatus;
    data['Note'] = note;
    return data;
  }
}
