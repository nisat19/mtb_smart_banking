/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';

class BranchRequestDOM {
  GlobalRequest? globalRequest;
  BranchRequestData? data;
  String? serviceType;

  BranchRequestDOM({this.globalRequest, this.data, this.serviceType});

  BranchRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data =
        json['Data'] != null ? BranchRequestData.fromJson(json['Data']) : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

class BranchRequestData {
  String? bankId;
  String? districtId;
  String? bankType;

  BranchRequestData({this.bankId, this.districtId, required  this.bankType});

  BranchRequestData.fromJson(Map<String, dynamic> json) {
    bankId = json['BankId'];
    districtId = json['DistrictId'];
    bankType = json['BankType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['BankId'] = bankId;
    data['DistrictId'] = districtId;
    data['BankType'] = bankType;
    return data;
  }
}
