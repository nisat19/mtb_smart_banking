/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */


import 'package:mtb_smart_banking/views/model/global_request.dart';
import 'package:mtb_smart_banking/views/model/personal_info/personal_data.dart';


//Password Reset initila validation with user id nad card or account no Request DOM
class PasswordResetVerificationReqDOM {
  GlobalRequest? globalRequest;
  PasswordResetVerificationReqData? data;

  PasswordResetVerificationReqDOM({this.globalRequest, this.data});

  PasswordResetVerificationReqDOM.fromJson(Map<String, dynamic> json) {
    globalRequest = json['GlobalRequest'] != null
        ? GlobalRequest.fromJson(json['GlobalRequest'])
        : null;
    data = json['Data'] != null ? PasswordResetVerificationReqData.fromJson(json['Data']) : null;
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


class PasswordResetVerificationReqData {
  String? appVersion;
  String? username;
  String? accountOrCardNo;

  PasswordResetVerificationReqData({this.appVersion, this.username, this.accountOrCardNo});

  PasswordResetVerificationReqData.fromJson(Map<String, dynamic> json) {
    appVersion = json['AppVersion'];
    username = json['Username'];
    accountOrCardNo = json['AccountOrCardNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AppVersion'] = this.appVersion;
    data['Username'] = this.username;
    data['AccountOrCardNo'] = this.accountOrCardNo;
    return data;
  }
}


//password reset for forget initial validation response
class PasswordResetVerificationResDOM {
  GlobalResponse? globalResponse;
  PasswordResetVerificationResData? data;

  PasswordResetVerificationResDOM({this.globalResponse, this.data});

  PasswordResetVerificationResDOM.fromJson(Map<String, dynamic> json) {
    globalResponse = json['GlobalResponse'] != null
        ? GlobalResponse.fromJson(json['GlobalResponse'])
        : null;
    data = json['Data'] != null ? PasswordResetVerificationResData.fromJson(json['Data']) : null;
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

class PasswordResetVerificationResData {
  String? resetReferenceCode;
  String? oTPReferenceCode;
  bool? smsOtpRequired;
  bool? emailOtpRequired;
  bool? cardPinRequired;

  PasswordResetVerificationResData(
      {this.resetReferenceCode,
      this.oTPReferenceCode,
      this.smsOtpRequired,
      this.emailOtpRequired,
      this.cardPinRequired});

  PasswordResetVerificationResData.fromJson(Map<String, dynamic> json) {
    resetReferenceCode = json['ResetReferenceCode'];
    oTPReferenceCode = json['OTPReferenceCode'];
    smsOtpRequired = json['SmsOtpRequired'];
    emailOtpRequired = json['EmailOtpRequired'];
    cardPinRequired = json['CardPinRequired'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ResetReferenceCode'] = resetReferenceCode;
    data['OTPReferenceCode'] = oTPReferenceCode;
    data['SmsOtpRequired'] = smsOtpRequired;
    data['EmailOtpRequired'] = emailOtpRequired;
    data['CardPinRequired'] = cardPinRequired;
    return data;
  }
}
