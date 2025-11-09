/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class BranchResponseDOM {
  GlobalResponse? globalResponse;
  List<BranchResponseData>? data;

  BranchResponseDOM({this.globalResponse, this.data});

  BranchResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <BranchResponseData>[];
      json['Data'].forEach((v) {
        data!.add(BranchResponseData.fromJson(v));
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

class BranchResponseData {
  int? iD;
  String? branchCode;
  String? branchName;
  String? branchAddress;
  String? routingNo;
  String? latitude;
  String? longitude;

  BranchResponseData(
      {this.iD,
      this.branchCode,
      this.branchName,
      this.branchAddress,
      this.routingNo,
      this.latitude,
      this.longitude});

  BranchResponseData.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    branchCode = json['BranchCode'];
    branchName = json['BranchName'];
    branchAddress = json['BranchAddress'];
    routingNo = json['RoutingNo'];
    latitude = json['Latitude'];
    longitude = json['Longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ID'] = iD;
    data['BranchCode'] = branchCode;
    data['BranchName'] = branchName;
    data['BranchAddress'] = branchAddress;
    data['RoutingNo'] = routingNo;
    data['Latitude'] = latitude;
    data['Longitude'] = longitude;
    return data;
  }
}