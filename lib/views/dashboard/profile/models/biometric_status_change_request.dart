/*
 * Created on Mon Sep 30 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';

class BiometricStatusChangeRequest {
  GlobalRequest? globalRequest;
  BiometricStatusChangeRequestData? data;

  BiometricStatusChangeRequest({this.globalRequest, this.data});

  BiometricStatusChangeRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? BiometricStatusChangeRequestData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class BiometricStatusChangeRequestData {
  bool? enable;
  String? deviceUniqueId;

  BiometricStatusChangeRequestData({this.enable, this.deviceUniqueId});

  BiometricStatusChangeRequestData.fromJson(Map<String, dynamic> json) {
    enable = json['Enable'];
    deviceUniqueId = json['DeviceUniqueId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['Enable'] = enable;
    data['DeviceUniqueId'] = deviceUniqueId;
    return data;
  }
}
