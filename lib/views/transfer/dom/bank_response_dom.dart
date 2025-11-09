/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class BankResponseDOM {
  GlobalResponse? globalResponse;
  List<BankData>? data;

  BankResponseDOM({this.globalResponse, this.data});

  BankResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <BankData>[];
      json['Data'].forEach((v) {
        data!.add(BankData.fromJson(v));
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

class BankData {
  int? iD;
  String? bankName;
  String? bankCode;
  String? routingNo;
  String? image;

  BankData({this.iD, this.bankName, this.bankCode, this.routingNo, this.image});

  BankData.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    bankName = json['BankName'];
    bankCode = json['BankCode'];
    routingNo = json['RoutingNo'];
    image = json['Image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ID'] = iD;
    data['BankName'] = bankName;
    data['BankCode'] = bankCode;
    data['RoutingNo'] = routingNo;
    data['Image'] = image;
    return data;
  }
}