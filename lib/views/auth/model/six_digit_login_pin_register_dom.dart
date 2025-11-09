/*
 * Created on Thu Mar 13 2025
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2025 Mutual Trust Bank PLC.
 */

//Request
import 'package:mtb_smart_banking/views/auth/model/verify_otp.dart';
import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

class SixDigitLoginPinRegisterRequestDOM {
  GlobalRequest? globalRequest;
  SixDigitLoginPinRegisterRequestData? data;

  SixDigitLoginPinRegisterRequestDOM({this.globalRequest, this.data});

  SixDigitLoginPinRegisterRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? SixDigitLoginPinRegisterRequestData.fromJson(json['Data'])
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

class SixDigitLoginPinRegisterRequestData {
  String? deviceUniqueId;
  OTPServiceVerification? oTPServiceVerification;

  SixDigitLoginPinRegisterRequestData(
      {this.deviceUniqueId, this.oTPServiceVerification});

  SixDigitLoginPinRegisterRequestData.fromJson(Map<String, dynamic> json) {
    deviceUniqueId = json['DeviceUniqueId'];
    oTPServiceVerification = json['OTPServiceVerification'] != null
        ? OTPServiceVerification.fromJson(json['OTPServiceVerification'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['DeviceUniqueId'] = deviceUniqueId;
    if (oTPServiceVerification != null) {
      data['OTPServiceVerification'] = oTPServiceVerification!.toJson();
    }
    return data;
  }
}

//Response
class SixDigitLoginPinRegisterResponseDOM {
  GlobalResponse? globalResponse;
  SixDigitLoginPinRegisterResponseData? data;

  SixDigitLoginPinRegisterResponseDOM({this.globalResponse, this.data});

  SixDigitLoginPinRegisterResponseDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? SixDigitLoginPinRegisterResponseData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class SixDigitLoginPinRegisterResponseData {
  String? loginDeviceId;

  SixDigitLoginPinRegisterResponseData({this.loginDeviceId});

  SixDigitLoginPinRegisterResponseData.fromJson(Map<String, dynamic> json) {
    loginDeviceId = json['LoginDeviceId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['LoginDeviceId'] = loginDeviceId;
    return data;
  }
}
