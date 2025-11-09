/*
 * Created on Tue Jan 21 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

//Request DOM
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class CurrencyRequestDom {
  GlobalRequest? globalRequest;
  String? serviceType;

  CurrencyRequestDom({this.globalRequest, this.serviceType});

  CurrencyRequestDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    serviceType = json['ServiceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['ServiceType'] = serviceType;
    return data;
  }
}

//Response DOM
class CurrencyResponseDom {
  GlobalResponse? globalResponse;
  List<CurrencyResponseData>? data;

  CurrencyResponseDom({this.globalResponse, this.data});

  CurrencyResponseDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    if (json['Data'] != null) {
      data = <CurrencyResponseData>[];
      json['Data'].forEach((v) {
        data!.add(CurrencyResponseData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CurrencyResponseData {
  String? name;
  String? title;

  CurrencyResponseData({this.name, this.title});

  CurrencyResponseData.fromJson(Map<String, dynamic> json) {
    name = json['Name'];
    title = json['Title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['Name'] = name;
    data['Title'] = title;
    return data;
  }
}
