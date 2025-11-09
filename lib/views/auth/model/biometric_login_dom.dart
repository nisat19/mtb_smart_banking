/*
 * Created on Tue Oct 01 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';

class BiometricLoginRequest {
  GlobalRequest? globalRequest;
  BiometricLoginRequestData? data;

  BiometricLoginRequest({this.globalRequest, this.data});

  BiometricLoginRequest.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? BiometricLoginRequestData.fromJson(json['Data']) : null;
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

class BiometricLoginRequestData {
  String? bioDeviceId;
  String? appsVersion;
  String? fcmId;

  BiometricLoginRequestData({this.bioDeviceId, this.appsVersion,this.fcmId});

  BiometricLoginRequestData.fromJson(Map<String, dynamic> json) {
    bioDeviceId = json['BioDeviceId'];
    appsVersion = json['AppsVersion'];
    fcmId = json['FcmId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['BioDeviceId'] = bioDeviceId;
    data['AppsVersion'] = appsVersion;
    data['FcmId'] = fcmId;
    return data;
  }
}