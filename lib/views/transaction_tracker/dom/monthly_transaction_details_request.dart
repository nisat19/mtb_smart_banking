/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';

class MonthlyTransactionDetalisRequestDOM {
  MonthlyTransactionDetalisRequestData? data;
  GlobalRequest? globalRequest;

  MonthlyTransactionDetalisRequestDOM({this.data, this.globalRequest});

  MonthlyTransactionDetalisRequestDOM.fromJson(Map<String, dynamic> json) {
    data = json['Data'] != null ? MonthlyTransactionDetalisRequestData.fromJson(json['Data']) : null;
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    return data;
  }
}

class MonthlyTransactionDetalisRequestData {
  String? month;
  String? year;

  MonthlyTransactionDetalisRequestData({this.month, this.year});

  MonthlyTransactionDetalisRequestData.fromJson(Map<String, dynamic> json) {
    month = json['Month'];
    year = json['Year'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Month'] = month;
    data['Year'] = year;
    return data;
  }
}