/*
 * Created on Wed Oct 09 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

//Request
class CardLimitUpdateRequest {
  GlobalRequest? globalRequest;
  CardLimitUpdateRequestData? data;

  CardLimitUpdateRequest({this.globalRequest, this.data});

  CardLimitUpdateRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CardLimitUpdateRequestData.fromJson(json['Data'])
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

class CardLimitUpdateRequestData {
  String? cardPAN;
  String? intlTransactionStatus;
  String? intlEcommerceStatus;
  String? contactlessStatus;
  String? intlDailyCountLimit;
  String? intlDailyAmountLimit;
  String? posDailyCountLimit;
  String? posPerTxnAmountLimit;
  OTPServiceVerification? oTPServiceVerification;

  CardLimitUpdateRequestData(
      {this.cardPAN,
      this.intlTransactionStatus,
      this.intlEcommerceStatus,
      this.contactlessStatus,
      this.intlDailyCountLimit,
      this.intlDailyAmountLimit,
      this.posDailyCountLimit,
      this.posPerTxnAmountLimit,
      this.oTPServiceVerification});

  CardLimitUpdateRequestData.fromJson(Map<String, dynamic> json) {
    cardPAN = json['CardPAN'];
    intlTransactionStatus = json['IntlTransactionStatus'];
    intlEcommerceStatus = json['IntlEcommerceStatus'];
    contactlessStatus = json['ContactlessStatus'];
    intlDailyCountLimit = json['IntlDailyCountLimit'];
    intlDailyAmountLimit = json['IntlDailyAmountLimit'];
    posDailyCountLimit = json['PosDailyCountLimit'];
    posPerTxnAmountLimit = json['PosPerTxnAmountLimit'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['CardPAN'] = cardPAN;
    data['IntlTransactionStatus'] = intlTransactionStatus;
    data['IntlEcommerceStatus'] = intlEcommerceStatus;
    data['ContactlessStatus'] = contactlessStatus;
    data['IntlDailyCountLimit'] = intlDailyCountLimit;
    data['IntlDailyAmountLimit'] = intlDailyAmountLimit;
    data['PosDailyCountLimit'] = posDailyCountLimit;
    data['PosPerTxnAmountLimit'] = posPerTxnAmountLimit;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}
