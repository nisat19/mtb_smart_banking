/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';

class TransactionLimitDetailsReqDom {
  GlobalRequest? globalRequest;
  TransactionLimitDetailsReqData? data;

  TransactionLimitDetailsReqDom({this.globalRequest, this.data});

  TransactionLimitDetailsReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? TransactionLimitDetailsReqData.fromJson(json['Data']) : null;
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

class TransactionLimitDetailsReqData {
  String? profileId;

  TransactionLimitDetailsReqData({this.profileId});

  TransactionLimitDetailsReqData.fromJson(Map<String, dynamic> json) {
    profileId = json['ProfileId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProfileId'] = profileId;
    return data;
  }
}
