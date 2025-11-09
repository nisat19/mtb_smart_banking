/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class TransactionListResponseDom {
  GlobalResponse? globalResponse;
  List<TransactionListResponseData>? data;

  TransactionListResponseDom({this.globalResponse, this.data});

  TransactionListResponseDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <TransactionListResponseData>[];
      json['Data'].forEach((v) {
        data!.add(TransactionListResponseData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TransactionListResponseData {
  String? profileId;
  String? profileName;
  String? serviceType;

  TransactionListResponseData({this.profileId, this.profileName, this.serviceType});

  TransactionListResponseData.fromJson(Map<String, dynamic> json) {
    profileId = json['ProfileId'];
    profileName = json['ProfileName'];
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProfileId'] = profileId;
    data['ProfileName'] = profileName;
    data['ServiceType'] = serviceType;
    return data;
  }
}
