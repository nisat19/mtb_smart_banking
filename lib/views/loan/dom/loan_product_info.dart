/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class LoanProductInfoResponseDOM {
  GlobalResponse? globalResponse;
  List<LoanProductInfoResponseData>? data;
  String? info;

  LoanProductInfoResponseDOM({this.globalResponse, this.data, this.info});

  LoanProductInfoResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <LoanProductInfoResponseData>[];
      json['Data'].forEach((v) {
        data!.add(LoanProductInfoResponseData.fromJson(v));
      });
    }
    info = json['Info'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['Info'] = info;
    return data;
  }
}

class LoanProductInfoResponseData {
  String? productName;
  int? tenureMin;
  int? tenureMax;
  int? interestRate;
  String? notes;

  LoanProductInfoResponseData(
      {this.productName,
      this.tenureMin,
      this.tenureMax,
      this.interestRate,
      this.notes});

  LoanProductInfoResponseData.fromJson(Map<String, dynamic> json) {
    productName = json['ProductName'];
    tenureMin = json['TenureMin'];
    tenureMax = json['TenureMax'];
    interestRate = json['InterestRate'];
    notes = json['Notes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ProductName'] = productName;
    data['TenureMin'] = tenureMin;
    data['TenureMax'] = tenureMax;
    data['InterestRate'] = interestRate;
    data['Notes'] = notes;
    return data;
  }
}
