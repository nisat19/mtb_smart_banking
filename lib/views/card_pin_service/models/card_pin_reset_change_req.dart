/*
 * Created on Mon Jan 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';

class CardPinResetChangeReq {
  GlobalRequest? globalRequest;
  CardPinResetChangeReqData? data;

  CardPinResetChangeReq({this.globalRequest, this.data});

  CardPinResetChangeReq.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CardPinResetChangeReqData.fromJson(json['Data'])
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

class CardPinResetChangeReqData {
  String? cardNumber;
  String? reason;
  String? cardExpiryDate;
  String? newCardPin;
  String? oldCardPin;
  OTPServiceVerification? oTPServiceVerification;

  CardPinResetChangeReqData(
      {this.cardNumber,
      this.reason,
      this.cardExpiryDate,
      this.newCardPin,
      this.oldCardPin,
      this.oTPServiceVerification});

  CardPinResetChangeReqData.fromJson(Map<String, dynamic> json) {
    cardNumber = json['CardNumber'];
    reason = json['Reason'];
    cardExpiryDate = json['CardExpiryDate'];
    newCardPin = json['NewCardPin'];
    oldCardPin = json['OldCardPin'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['CardNumber'] = cardNumber;
    data['Reason'] = reason;
    data['CardExpiryDate'] = cardExpiryDate;
    data['NewCardPin'] = newCardPin;
    data['OldCardPin'] = oldCardPin;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}
