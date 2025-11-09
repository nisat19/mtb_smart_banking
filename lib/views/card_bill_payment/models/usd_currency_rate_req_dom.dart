/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';

class UsdCurrencyRateReqDom {
  GlobalRequest? globalRequest;
  String? uSDAmount;

  UsdCurrencyRateReqDom({this.globalRequest, this.uSDAmount});

  UsdCurrencyRateReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    uSDAmount = json['USDAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    data['USDAmount'] = uSDAmount;
    return data;
  }
}
