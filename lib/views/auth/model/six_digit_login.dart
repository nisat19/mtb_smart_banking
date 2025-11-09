/*
 * Created on Mon Mar 17 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';

class SixDigitLoginDOM {
  GlobalRequest? globalRequest;
  SixDigitLoginData? data;

  SixDigitLoginDOM({this.globalRequest, this.data});

  SixDigitLoginDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data =
        json['Data'] != null ? SixDigitLoginData.fromJson(json['Data']) : null;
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

class SixDigitLoginData {
  String? password;
  String? appsVersion;
  String? pinDeviceId;
  String? fcmId;

  SixDigitLoginData(
      {this.password, this.appsVersion, this.pinDeviceId, this.fcmId});

  SixDigitLoginData.fromJson(Map<String, dynamic> json) {
    password = json['Password'];
    appsVersion = json['AppsVersion'];
    pinDeviceId = json['PinDeviceId'];
    fcmId = json['FcmId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['Password'] = password;
    data['AppsVersion'] = appsVersion;
    data['PinDeviceId'] = pinDeviceId;
    data['FcmId'] = fcmId;
    return data;
  }
}
