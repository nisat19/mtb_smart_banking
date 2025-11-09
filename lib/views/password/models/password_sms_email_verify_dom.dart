/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';

//Verify SMS Email OTP Request DOM
class PasswordSmsEmailVerifyReqDom {
  GlobalRequest? globalRequest;
  PasswordSmsEmailVerifyReqData? data;

  PasswordSmsEmailVerifyReqDom({this.globalRequest, this.data});

  PasswordSmsEmailVerifyReqDom.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? PasswordSmsEmailVerifyReqData.fromJson(json['Data'])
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

class PasswordSmsEmailVerifyReqData {
  String? appVersion;
  String? verificationCode;
  String? verificationMedia;
  String? resetReferenceCode;
  String? oTPReferenceCode;

  PasswordSmsEmailVerifyReqData(
      {this.appVersion,
      this.verificationCode,
      this.verificationMedia,
      this.resetReferenceCode,
      this.oTPReferenceCode});

  PasswordSmsEmailVerifyReqData.fromJson(Map<String, dynamic> json) {
    appVersion = json['AppVersion'];
    verificationCode = json['VerificationCode'];
    verificationMedia = json['VerificationMedia'];
    resetReferenceCode = json['ResetReferenceCode'];
    oTPReferenceCode = json['OTPReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AppVersion'] = this.appVersion;
    data['VerificationCode'] = this.verificationCode;
    data['VerificationMedia'] = this.verificationMedia;
    data['ResetReferenceCode'] = this.resetReferenceCode;
    data['OTPReferenceCode'] = this.oTPReferenceCode;
    return data;
  }
}

//Password sms email otp verify response dom

class PasswordSmsEmailVerifyResDom {
  GlobalResponse? globalResponse;
  PasswordSmsEmailVerifyResData? data;

  PasswordSmsEmailVerifyResDom({this.globalResponse, this.data});

  PasswordSmsEmailVerifyResDom.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null
        ? PasswordSmsEmailVerifyResData.fromJson(json['Data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (globalResponse != null) {
      data['GlobalResponse'] = globalResponse!.toJson();
    }
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class PasswordSmsEmailVerifyResData {
  String? oTPReferenceCode;

  PasswordSmsEmailVerifyResData({this.oTPReferenceCode});

  PasswordSmsEmailVerifyResData.fromJson(Map<String, dynamic> json) {
    oTPReferenceCode = json['OTPReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OTPReferenceCode'] = oTPReferenceCode;
    return data;
  }
}

//Resend sms email OTP verification request
class ResendSmsEmailOTPReqDOM {
  GlobalRequest? globalRequest;
  ResendSmsEmailOTPReqData? data;

  ResendSmsEmailOTPReqDOM({this.globalRequest, this.data});

  ResendSmsEmailOTPReqDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null
        ? ResendSmsEmailOTPReqData.fromJson(json['Data'])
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

class ResendSmsEmailOTPReqData {
  String? appVersion;
  String? verificationMedia;
  String? resetReferenceCode;

  ResendSmsEmailOTPReqData(
      {this.appVersion, this.verificationMedia, this.resetReferenceCode});

  ResendSmsEmailOTPReqData.fromJson(Map<String, dynamic> json) {
    appVersion = json['AppVersion'];
    verificationMedia = json['VerificationMedia'];
    resetReferenceCode = json['ResetReferenceCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AppVersion'] = appVersion;
    data['VerificationMedia'] = verificationMedia;
    data['ResetReferenceCode'] = resetReferenceCode;
    return data;
  }
}
