/*
 * Created on Sun Dec 29 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class AirportRequestResponseDom {
  GlobalResponse? globalResponse;
  AirportRequestResponseData? data;

  AirportRequestResponseDom({this.globalResponse, this.data});

  AirportRequestResponseDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? AirportRequestResponseData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class AirportRequestResponseData {
  String? orderRefNo;
  String? notes;

  AirportRequestResponseData({this.orderRefNo, this.notes});

  AirportRequestResponseData.fromJson(Map<String, dynamic> json) {
    orderRefNo = json['OrderRefNo'];
    notes = json['Notes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['OrderRefNo'] = orderRefNo;
    data['Notes'] = notes;
    return data;
  }
}
