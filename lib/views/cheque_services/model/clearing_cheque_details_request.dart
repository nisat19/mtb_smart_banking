/*
 * Created on Thu Sep 26 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';

class ClearingChequeDetailsRequest {
  GlobalRequest? globalRequest;
  ClearingChequeDetailsRequestData? data;

  ClearingChequeDetailsRequest({this.globalRequest, this.data});

  ClearingChequeDetailsRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? ClearingChequeDetailsRequestData.fromJson(json['Data'])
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

class ClearingChequeDetailsRequestData {
  String? accountNo;
  String? chequeType;

  ClearingChequeDetailsRequestData({this.accountNo, this.chequeType});

  ClearingChequeDetailsRequestData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
    chequeType = json['ChequeType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['AccountNo'] = accountNo;
    data['ChequeType'] = chequeType;
    return data;
  }
}

