/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';

class ChequeBookSummaryRequest {
  GlobalRequest? globalRequest;
  ChequeBookSummaryRequestData? data;

  ChequeBookSummaryRequest({this.globalRequest, this.data});

  ChequeBookSummaryRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? ChequeBookSummaryRequestData.fromJson(json['Data'])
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

class ChequeBookSummaryRequestData {
  String? accountNo;

  ChequeBookSummaryRequestData({this.accountNo});

  ChequeBookSummaryRequestData.fromJson(Map<String, dynamic> json) {
    accountNo = json['AccountNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AccountNo'] = accountNo;
    return data;
  }
}
