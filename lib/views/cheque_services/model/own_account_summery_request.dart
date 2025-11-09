/*
 * Created on Thu Sep 26 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */
import 'package:mtb_smart_banking/views/model/global_request.dart';

class OwnAccountSummeryRequest {
  GlobalRequest? globalRequest;
  String? serviceType;

  OwnAccountSummeryRequest({this.globalRequest, this.serviceType});

  OwnAccountSummeryRequest.fromJson(Map<String, dynamic> json) {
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
