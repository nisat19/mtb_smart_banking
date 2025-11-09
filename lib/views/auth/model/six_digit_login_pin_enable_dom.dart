/*
 * Created on Mon Mar 17 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';

class SixDigitLoginPinEnableRequestDOM {
  GlobalRequest? globalRequest;
  SixDigitLoginPinEnableRequestData? data;

  SixDigitLoginPinEnableRequestDOM({this.globalRequest, this.data});

  SixDigitLoginPinEnableRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? SixDigitLoginPinEnableRequestData.fromJson(json['Data'])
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

class SixDigitLoginPinEnableRequestData {
  String? deviceUniqueId;
  bool? enable;

  SixDigitLoginPinEnableRequestData({this.deviceUniqueId, this.enable});

  SixDigitLoginPinEnableRequestData.fromJson(Map<String, dynamic> json) {
    deviceUniqueId = json['DeviceUniqueId'];
    enable = json['Enable'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['DeviceUniqueId'] = deviceUniqueId;
    data['Enable'] = enable;
    return data;
  }
}
