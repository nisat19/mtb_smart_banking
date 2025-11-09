/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';

class PasswordResetFinalRequestDOM {
  GlobalRequest? globalRequest;
  PasswordResetFinalRequestData? data;

  PasswordResetFinalRequestDOM({this.globalRequest, this.data});

  PasswordResetFinalRequestDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? PasswordResetFinalRequestData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalRequest != null) {
      data['GlobalRequest'] = globalRequest!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class PasswordResetFinalRequestData {
  String? appVersion;
  String? resetReferenceCode;
  String? newPassword;
  String? confirmPassword;
  String? oTPReferenceCode;

  PasswordResetFinalRequestData(
      {this.appVersion,
      this.resetReferenceCode,
      this.newPassword,
      this.confirmPassword,
      this.oTPReferenceCode});

  PasswordResetFinalRequestData.fromJson(Map<String, dynamic> json) {
    appVersion = json['AppVersion'];
    resetReferenceCode = json['ResetReferenceCode'];
    newPassword = json['NewPassword'];
    confirmPassword = json['ConfirmPassword'];
    oTPReferenceCode = json['OTPReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AppVersion'] = this.appVersion;
    data['ResetReferenceCode'] = this.resetReferenceCode;
    data['NewPassword'] = this.newPassword;
    data['ConfirmPassword'] = this.confirmPassword;
    data['OTPReferenceCode'] = this.oTPReferenceCode;
    return data;
  }
}
