/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';

class CreditCardDetailsReqDom {
  GlobalRequest? globalRequest;
  CreditCardDetailsReqData? data;

  CreditCardDetailsReqDom({this.globalRequest, this.data});

  CreditCardDetailsReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? CreditCardDetailsReqData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class CreditCardDetailsReqData {
  String? cardPAN;
  String? cardAccountNo;
  String? clientId;

  CreditCardDetailsReqData({this.cardPAN, this.cardAccountNo, this.clientId});

  CreditCardDetailsReqData.fromJson(Map<String, dynamic> json) {
    cardPAN = json['CardPAN'];
    cardAccountNo = json['CardAccountNo'];
    clientId = json['ClientId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['CardPAN'] = cardPAN;
    data['CardAccountNo'] = cardAccountNo;
    data['ClientId'] = clientId;
    return data;
  }
}
