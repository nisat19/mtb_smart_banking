/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class DistrictResponseDOM {
 GlobalResponse? globalResponse;
  List<DistrictResponseData>? data;

  DistrictResponseDOM({this.globalResponse, this.data});

  DistrictResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <DistrictResponseData>[];
      json['Data'].forEach((v) {
        data!.add(DistrictResponseData.fromJson(v));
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

class DistrictResponseData {
  int? iD;
  String? districtCode;
  String? districtName;

  DistrictResponseData({this.iD, this.districtCode, this.districtName});

  DistrictResponseData.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    districtCode = json['DistrictCode'];
    districtName = json['DistrictName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ID'] = iD;
    data['DistrictCode'] = districtCode;
    data['DistrictName'] = districtName;
    return data;
  }
}